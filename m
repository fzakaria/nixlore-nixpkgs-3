From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Host lookup fails when using wins nss plugin.
Date: Thu, 09 Apr 2020 21:36:08 +0000
Message-ID: <43607.c611764463@nixpkgs.nixlore.dev>
In-Reply-To: <43607@nixpkgs.nixlore.dev>
References: <43607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43607#issuecomment-611764463
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An empty test vm should be enough. As in
```
# go to a nixpkgs checkout, in my case at 939fcdcbddf5713552a9a4ed61389f13f4a88188
unset NIX_PATH  # this part is important
nix-build nixos --arg configuration '{ users.users.root.password = "asdf"; }' -A vm
./result/bin/run-nixos-vm
```
Log in as `root` with password `asdf`. Observe `nscd.service` is running, e.g. with `systemctl`.
Run `getent passwd`. Observe no `Dynamic User`. There really should be one, as `nscd` itself is running as one. Run something like `strace -f -s 5000 getent passwd`. See that no attempt to open a connection to nscd is made and getent tries and fails to load `libnss_systemd.so.2`.
