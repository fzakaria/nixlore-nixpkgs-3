From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microcodeIntel: 20180312 -> 20180807 and iucode-tool: init at 2.3.1
Date: Thu, 16 Aug 2018 06:43:26 +0000
Message-ID: <45101.rc210490542@nixpkgs.nixlore.dev>
In-Reply-To: <45101.patch.fda7df678ddc@nixpkgs.nixlore.dev>
References: <45101@nixpkgs.nixlore.dev> <45101.patch.fda7df678ddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45101#discussion_r210490542
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/microcode/iucode-tool.nix b/pkgs/os-specific/linux/microcode/iucode-tool.nix
> @@ -0,0 +1,25 @@
> [...]
> +  enableParallalBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Intel® 64 and IA-32 processor microcode tool";
> +    homepage = https://gitlab.com/iucode-tool/iucode-tool;
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ peterhoeg ];
> +    platforms = platforms.linux;

Can you restrict platforms to x86? The tool uses `cpuid` which is processor specific.
