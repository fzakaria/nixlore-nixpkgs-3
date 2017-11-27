From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-info one-liner from issue template don't work on darwin
Date: Mon, 27 Nov 2017 03:46:06 +0000
Message-ID: <32088.c347071859@nixpkgs.nixlore.dev>
In-Reply-To: <32088@nixpkgs.nixlore.dev>
References: <32088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32088#issuecomment-347071859
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After removing i get this error:

```
imac:~ davidak$ nix-shell -p nix-info --run "nix-info -m"
error: file ‘nixpkgs’ was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:13
```

I'm able to install and run it:

```
imac:~ davidak$ nix-env -i nix-info
warning: there are multiple derivations named ‘nix-info’; using the first one
installing ‘nix-info’

imac:~ davidak$ nix-info -m
error: file ‘nixpkgs’ was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:9
 - system: `0`
 - host os: `Darwin 14.5.0, macOS 10.10.5`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.13`
 - channels(davidak): `"nixpkgs-18.03pre121255.45a85eaceb"`
 - channels(root): `""`
error: file ‘nixpkgs’ was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:1
 - nixpkgs: `0`
```

So just deleting it seams to break everything. I added the unstable channel and update it. Now it works!

```
imac:~ davidak$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 14.5.0, macOS 10.10.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.13`
 - channels(davidak): `"nixpkgs-18.03pre121255.45a85eaceb"`
 - channels(root): `"nixpkgs-18.03pre121255.45a85eaceb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Thanks for the help!
