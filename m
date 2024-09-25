From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkmanager.appendNameservers doesn't do anything
Date: Wed, 25 Sep 2024 09:51:19 +0000
Message-ID: <65925.c2373608794@nixpkgs.nixlore.dev>
In-Reply-To: <65925@nixpkgs.nixlore.dev>
References: <65925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65925#issuecomment-2373608794
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell it's correct that `resolvconf -l` does not show the additional nameservers as they are written directly into `/etc/resolv.conf` by the dispatcher script.

`resolvconf` afaict uses the files in `/run/resolveconf/interface` to create the output of `-l`.
`/run/resolvconf/interfaces/NetworkManager` does not contain the additional nameservers, as they are added by the dispatcher script.

I *think* the flow is something like this:

1. NetworkManager creates the `/run/resolvconf/interfaces/NetworkManager` file
2. NetworkManager calls resolveconf to write the new `/etc/resolv.conf`
3. NetworkManager runs the dispatcher script which extends `/etc/resolv.conf` with `appendNameservers` & `insertNameservers`

So overall it is really janky and not at all obvious.
I think `appendNameservers` & `insertNameservers` are better suited when not using `resolvconf`:
- disabling resolvconf: `networking.resolvconf.enable = false;`
- changing rc-manager: `networking.networkmanager.settings.main.rc-manager` to `"file"` or `"symlink"`.

The workaround from @l0b0 

> Adding the host to networking.nameservers instead worked. The original bug report stands, since networking.nameservers are added before the DHCP name server(s), while appendNameservers should add secondary etc. name servers.

is also good if one does not want to disable `resolvconf`, as it results in the creation of `/run/resolvconf/interfaces/static` which then also shows up with `resolvconf -l`. In my tests the nameservers from `networking.nameservers` were added after the NetworkManager nameservers. 

I hope this helps someone who stumbles upon this :slightly_smiling_face: 

---

@jtojnar what do you think about this? Should we directly expose `rc-manager` via the module and add assertions that prevent the usage of `appendNameservers` & `insertNameservers` when `rc-manager` is not `"file"` or `"symlink"` and when `networking.resolvconf` is enabled?
