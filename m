From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microcodeIntel: 20180312 -> 20180807 and iucode-tool: init at 2.3.1
Date: Thu, 16 Aug 2018 08:55:09 +0000
Message-ID: <45101.rc210522313@nixpkgs.nixlore.dev>
In-Reply-To: <45101.rc210490367@nixpkgs.nixlore.dev>
References: <45101@nixpkgs.nixlore.dev> <45101.rc210490367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45101#discussion_r210522313
X-GitHub-Login: peterhoeg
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

Arch Linux includes it (it's a relatively new addition to the microcode distribution) but the problem is that in order to safely apply them, various kernel patches must be in place. I don't know if they are, so I ripped it out again.
