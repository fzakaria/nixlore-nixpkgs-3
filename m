From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.50 -> 5.51
Date: Wed, 30 Oct 2019 16:08:41 +0000
Message-ID: <69460.rc340713664@nixpkgs.nixlore.dev>
In-Reply-To: <69460.rc340694000@nixpkgs.nixlore.dev>
References: <69460@nixpkgs.nixlore.dev> <69460.rc340694000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69460#discussion_r340713664
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15619,9 +15619,13 @@ in
> [...]
> -    enableWiimote = true;
> +    enableHealth = true;
> +    enableMesh = true;
>      enableMidi = true;
> +    enableNfc = true;
> +    enableSap = true;
>      enableSixaxis = true;
> +    enableWiimote = true;

the xxxFull pattern is usually to reduce closure size, either the nonFull version is bloated, or there's an insignificant difference:

```
[09:06:37] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix-build -A bluez
/nix/store/qhiqw4g1nalyxmzbr2skc14d1dcghgbw-bluez-5.50
[09:06:45] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix path-info -Sh ./result
/nix/store/qhiqw4g1nalyxmzbr2skc14d1dcghgbw-bluez-5.50   183.1M
[08:52:58] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix-build -A bluezFull
these paths will be fetched (1.28 MiB download, 7.71 MiB unpacked):
  /nix/store/l85pyxn643sd6n768s0rla4aczhsc64d-bluez-5.50
copying path '/nix/store/l85pyxn643sd6n768s0rla4aczhsc64d-bluez-5.50' from 'https://cache.nixos.org'...
/nix/store/l85pyxn643sd6n768s0rla4aczhsc64d-bluez-5.50
[09:07:00] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix path-info -Sh ./result
/nix/store/l85pyxn643sd6n768s0rla4aczhsc64d-bluez-5.50   184.9M
```
1% difference doesn't seem like much to me
