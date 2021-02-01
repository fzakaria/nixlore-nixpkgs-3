From: "netvl" <netvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Mon, 01 Feb 2021 10:35:41 +0000
Message-ID: <69414.c770755154@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-770755154
X-GitHub-Login: netvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is the correct place to ask, but is this a blocker for using networkd inside the containers? Currently it seems that using `networking.useNetworkd = true` inside the container configuration:
```
containers.example = {
  config = { ... }: {
    networking.useNetworkd = true;
  }
}
```
results in an error:
```
Failed assertions:
- Using host resolv.conf is not supported with systemd-resolved
```
which I don't know how to fix.

I need this for correct setup of `--network-zone`-based containers, where networkd on the host uses `80-container-vz.network`, while in the container it uses `80-container-host0.network`. I can add these units to the system configuration by linking `etc/system/network/80-*.network` files to the corresponding files in the `systemd` package (and it seems to work correctly for the host machine), but when I enable networkd in the container, nixos-rebuild fails with the above error.

Alternatively, I'm okay with setting up containers directly with nspawn systemd units, but I don't have enough knowledge to correctly set up the NixOS configuration -> machine image (or whatever it is called) conversion; is there any example of how to do it somewhere?

---

Edit: ok, I'm not quite sure why, but it seems that contrary to what the options docs say (https://search.nixos.org/options?channel=unstable&show=networking.useHostResolvConf&from=0&size=30&sort=relevance&query=resolv), it seems that this option was `true` for me by default. Setting it to `false` explicitly removed this particular error, although it seems there are still other issues I have to resolve...
