From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moolticute: init at 0.30.8
Date: Tue, 22 Jan 2019 07:40:26 +0000
Message-ID: <54090.rc249667158@nixpkgs.nixlore.dev>
In-Reply-To: <54090.rc249580880@nixpkgs.nixlore.dev>
References: <54090@nixpkgs.nixlore.dev> <54090.rc249580880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54090#discussion_r249667158
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/moolticute/udev.nix b/pkgs/applications/misc/moolticute/udev.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "moolticute-udev-${version}";
> +  version = "0.30.8";
> +
> +  src = fetchurl {
> +    url = "https://github.com/mooltipass/moolticute/archive/v${version}.tar.gz";

ok then just install udev rules to separate output.
```
...
outputs = [ "out" "udev" ];
preInstall = ''
    mkdir -p $udev/lib/udev/rules.d
    sed -n '/^ \+cat > "$tmpfile" <<- EOF$/,/^EOF$/p' data/moolticute.sh | sed '1d;$d' \
      > $udev/lib/udev/rules.d/50-mooltipass.rules  
'';
...
```
Then you can set all-packages as:
```
  moolticute = libsForQt5.callPackage ../applications/misc/moolticute { };

  moolticute-udev = moolticute.udev; # or maybe just drop this?
```
Both `moolticute` and `moolticute.udev` should work as `services.udev.packages` packages. The second one won't depend on Qt, you can check that yourself with `nix-store -qR $(nix-build -A moolticute.udev)`
