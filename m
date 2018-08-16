From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microcodeIntel: 20180312 -> 20180807 and iucode-tool: init at 2.3.1
Date: Thu, 16 Aug 2018 06:42:21 +0000
Message-ID: <45101.rc210490367@nixpkgs.nixlore.dev>
In-Reply-To: <45101.patch.ff246c464dac@nixpkgs.nixlore.dev>
References: <45101@nixpkgs.nixlore.dev> <45101.patch.ff246c464dac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45101#discussion_r210490367
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/microcode/intel.nix b/pkgs/os-specific/linux/microcode/intel.nix
> @@ -1,27 +1,26 @@
> [...]
> -  '';
> -
>    installPhase = ''
> +    runHook preInstall
> +
>      mkdir -p $out kernel/x86/microcode
> -    mv microcode.bin kernel/x86/microcode/GenuineIntel.bin
> +    iucode_tool -w kernel/x86/microcode/GenuineIntel.bin intel-ucode{,-with-caveats}/

What is intel-ucode-with-caveats?
