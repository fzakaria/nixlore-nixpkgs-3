From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Thu, 28 May 2020 15:40:15 +0000
Message-ID: <73795.c635427580@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-635427580
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sauyon Yeah HM does have a [fontconfig module](https://github.com/rycee/home-manager/blob/45abf3d38a2b51c00c347cab6950f3734e023bba/modules/misc/fontconfig.nix#LC1). It produces a fontconfig cache and a configuration that, if I recall correctly, is necessary for working user installed fonts on both NixOS and non-NixOS.

I install a bunch of fonts through the HM `home.packages` option (including some that includes additional configuration files in `…/etc/fonts/conf.d`) and the generated configuration on my system is
```xml
<fontconfig>
  <include ignore_missing="yes">/nix/store/303g5xci3s6h1yj9d0n2zp2x9b45fwb2-home-manager-path/etc/fonts/conf.d</include>
  <include ignore_missing="yes">/nix/store/303g5xci3s6h1yj9d0n2zp2x9b45fwb2-home-manager-path/etc/fonts/fonts.conf</include>

  <dir>/nix/store/303g5xci3s6h1yj9d0n2zp2x9b45fwb2-home-manager-path/lib/X11/fonts</dir>
  <dir>/nix/store/303g5xci3s6h1yj9d0n2zp2x9b45fwb2-home-manager-path/share/fonts</dir>
  <dir>/home/rycee/.nix-profile/lib/X11/fonts</dir>
  <dir>/home/rycee/.nix-profile/share/fonts</dir>

  <cachedir>/nix/store/303g5xci3s6h1yj9d0n2zp2x9b45fwb2-home-manager-path/lib/fontconfig/cache</cachedir>
</fontconfig>
```
If fontconfig 2.13 makes this configuration unnecessary then I'd be very happy. I tried to search for some kind of description of changes in fontconfig 2.13 but only found the commit logs, which is not very helpful. Does anybody happen to have a link to a higher level changelog?

Edit: Oh, and recently somebody made a PR that extends the HM fontconfig module to seemingly model most of it in Nix. See https://github.com/rycee/home-manager/pull/1268
