From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass-ui: init at 0.7.0
Date: Thu, 09 Jul 2020 00:48:40 +0000
Message-ID: <86169.rc451902150@nixpkgs.nixlore.dev>
In-Reply-To: <86169.patch.5e1cf2dbc31a@nixpkgs.nixlore.dev>
References: <86169@nixpkgs.nixlore.dev> <86169.patch.5e1cf2dbc31a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86169#discussion_r451902150
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gopass-ui/default.nix b/pkgs/applications/misc/gopass-ui/default.nix
> @@ -0,0 +1,221 @@
> [...]
> +    jest --testRegex '\.test\.tsx?$'
> +  '';
> +
> +  installPhase = ''
> +    ${if stdenv.isDarwin then ''
> +      declare out_elec_bundle_dir="$out/Applications"
> +      declare out_elec_exe="$out_elec_bundle_dir/Gopass UI.app/Contents/MacOS/Gopass UI"
> +      declare out_elec_asar="$out_elec_bundle_dir/Gopass UI/Contents/Resources/app.asar"

Unquoted path to .asar contains whitespace:
```sh
$ cat result/Applications/Gopass\ UI.app/Contents/MacOS/Gopass\ UI
#! /nix/store/my66alsy3dhj9iz9s3sq7c9sni1b1a2d-bash-4.4-p23/bin/bash -e
exec -a "$0" "/nix/store/ifx4mjs31j6bbkm5z7agn1li1gmrjh9f-gopass-ui-0.7.0/Applications/Gopass UI.app/Contents/MacOS/.Gopass UI-wrapped"  /nix/store/ifx4mjs31j6bbkm5z7agn1li1gmrjh9f-gopass-ui-0.7.0/Applications/Gopass UI/Contents/Resources/app.asar "$@"
```
