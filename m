From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't remove channel with nix-channel
Date: Mon, 22 Apr 2019 14:16:54 +0000
Message-ID: <54313.c485429906@nixpkgs.nixlore.dev>
In-Reply-To: <54313@nixpkgs.nixlore.dev>
References: <54313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54313#issuecomment-485429906
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR I solved my issue !

---

I had theses channels :
* `nixos` <-- settled by `nix-channels`'s file, i want this
* `nixos-unstable` <-- settled by `nix-channels`'s file, i want this
* `unstable` <-- the one that i don't want

---

### I found that `nix-channels` and `nix-info` don't have the same source of truth

[`nix-channels` uses the `$HOME/.nix-channels`'s file](https://github.com/NixOS/nix/blob/master/src/nix-channel/nix-channel.cc#L167) to know the available channels for the current user

[I use](https://gitlab.com/pinage404/dotfiles/blob/nixos/config/nixpkgs/home.nix#L9) a [`home-manager` feature](https://github.com/rycee/home-manager/blob/4aa07c3547773b798e15666d8599d5650aaf110b/doc/release-notes/rl-1903.xml#L37) to write [the content of this file](https://gitlab.com/pinage404/dotfiles/blob/nixos/config/nixpkgs/nix-channels) (maybe it's not a good idea, i don't know)

In the other hand, [`nix-info` looks in the `/nix/var/nix/profiles/per-user` folder](https://github.com/NixOS/nixpkgs/blob/73debdc298aeb28fe1a86a0b230b34cb11ea5d93/pkgs/tools/nix/info/info.sh#L105)

Where there was the 3 channels :
```bash
 ll /nix/var/nix/profiles/per-user/pinage404/channels/
total 20
dr-xr-xr-x 2 root root 4096  1 janv.  1970 binary-caches
lrwxrwxrwx 1 root root   60  1 janv.  1970 manifest.nix -> /nix/store/919fi355qd27qdrkhvjxxxja18zx0mvi-env-manifest.nix
lrwxrwxrwx 1 root root   80  1 janv.  1970 nixos -> /nix/store/97i7cgj6bhzk85wrs3pwlav9w7gn2bgh-nixos-19.03.172286.8ea36d73256/nixos
lrwxrwxrwx 1 root root  100  1 janv.  1970 nixos-unstable -> /nix/store/w36wxr1p3f92jzsgiicbnm9cydwhj1y9-nixos-unstable-19.09pre175916.1fc591f9a5b/nixos-unstable
lrwxrwxrwx 1 root root   61  1 janv.  1970 unstable -> /nix/store/k989d02520rrrc99cb39xw9fxiwpysh4-unstable/unstable
```
The file `/nix/var/nix/profiles/per-user/pinage404/channels/manifest.nix` had this content (which i have reformated for GitHub for better readability)
```nix
[
	{
		meta = {};
		name = "nixos-19.03.172286.8ea36d73256";
		out = { outPath = "/nix/store/97i7cgj6bhzk85wrs3pwlav9w7gn2bgh-nixos-19.03.172286.8ea36d73256"; };
		outPath = "/nix/store/97i7cgj6bhzk85wrs3pwlav9w7gn2bgh-nixos-19.03.172286.8ea36d73256";
		outputs = [ "out" ];
		system = "x86_64-linux";
		type = "derivation";
	}
	{
		meta = {};
		name = "nixos-unstable-19.09pre175916.1fc591f9a5b";
		out = { outPath = "/nix/store/w36wxr1p3f92jzsgiicbnm9cydwhj1y9-nixos-unstable-19.09pre175916.1fc591f9a5b"; };
		outPath = "/nix/store/w36wxr1p3f92jzsgiicbnm9cydwhj1y9-nixos-unstable-19.09pre175916.1fc591f9a5b";
		outputs = [ "out" ];
		system = "x86_64-linux";
		type = "derivation";
	}
	{
		meta = {};
		name = "unstable";
		out = { outPath = "/nix/store/k989d02520rrrc99cb39xw9fxiwpysh4-unstable"; };
		outPath = "/nix/store/k989d02520rrrc99cb39xw9fxiwpysh4-unstable";
		outputs = [ "out" ];
		system = "x86_64-linux";
		type = "derivation";
	}
]
```
---

I don't know if i should mention the last commiters to know what should be **the** source of thruth

---

To solves this issue, i removed the `home-manager` configuration that write the `nix-channels` file
```nix
file.".nix-channels".source = ./nix-channels;
```
then i removed the unwanted channel
```sh
nix-channel --remove unstable
```
then i restored my `home-manager` configuration

and now, success, `nix-info --markdown` doesn't give me the `unstable` channel
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.34, NixOS, 19.03.172138.5c52b25283a (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(pinage404): `"nixos-19.03.172286.8ea36d73256, nixos-unstable-19.09pre175916.1fc591f9a5b"`
 - channels(root): `"nixos-19.03.172138.5c52b25283a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
