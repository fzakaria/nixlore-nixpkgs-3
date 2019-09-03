From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-utils: init at 4.10
Date: Tue, 03 Sep 2019 03:52:59 +0000
Message-ID: <67836.rc320083183@nixpkgs.nixlore.dev>
In-Reply-To: <67836.patch.d977d48baf8c@nixpkgs.nixlore.dev>
References: <67836@nixpkgs.nixlore.dev> <67836.patch.d977d48baf8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67836#discussion_r320083183
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreboot-utils/default.nix b/pkgs/tools/misc/coreboot-utils/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    acpidump-all = generic {
> +      pname = "acpidump-all";
> +      path = "util/acpi";
> +      meta.description = "Walk through all ACPI tables with their addresses";
> +      buildInputs = [ makeWrapper ];
> +      buildPhase = " ";
> +      installPhase = "install -Dm755 acpidump-all $out/bin/acpidump-all";
> +      postFixup = ''wrapProgram "$out/bin/acpidump-all" --set PATH "${stdenv.lib.makeBinPath [coreutils acpica-tools iasl gnugrep gnused file]}"'';

Can you actually make this multline, or use `"` and escape with `\`

this might look nice
```
postFixup = let 
  binPath = [ coreutils  acpica-tools iasl gnugrep  gnused  file ];
in "wrapProgram $out/bin/acpidump-all --set PATH ${stdenv.lib.makeBinPath binPath}";
