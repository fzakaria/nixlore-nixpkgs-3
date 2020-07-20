From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kloak: init at v0.2
Date: Mon, 20 Jul 2020 00:53:55 +0000
Message-ID: <86824.rc456979204@nixpkgs.nixlore.dev>
In-Reply-To: <86824.rc456876560@nixpkgs.nixlore.dev>
References: <86824@nixpkgs.nixlore.dev> <86824.rc456876560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86824#discussion_r456979204
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kloak/default.nix b/pkgs/os-specific/linux/kloak/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ./kloak ./eventcap $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Keystroke-level online anonymization kernel: obfuscates typing behavior at the device level";
> +    longDescription = "Note that this requires loading the 'uinput' kernel module.";

Perhaps not though I've seen basic usage notes in this field for other packages. Would a preferred alternative be a wrapper script to echo a warning if this kernel module is not loaded?
