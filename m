From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] real_time_config_quick_scan: init at unstable-2020-01-16
Date: Mon, 03 Aug 2020 18:55:03 +0000
Message-ID: <78998.rc464601734@nixpkgs.nixlore.dev>
In-Reply-To: <78998.patch.f2e529a167c7@nixpkgs.nixlore.dev>
References: <78998@nixpkgs.nixlore.dev> <78998.patch.f2e529a167c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78998#discussion_r464601734
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/real_time_config_quick_scan/default.nix b/pkgs/applications/audio/real_time_config_quick_scan/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    done
> +    # Install doc files:
> +    install -D COPYING  "$out/share/doc/COPYING"
> +    install -D README.md  "$out/share/doc/README.md"
> +    # Install Executable scripts:
> +    install -Dm 755 realTimeConfigQuickScan.pl "$out/bin/realTimeConfigQuickScan"
> +    install -Dm 755 QuickScan.pl "$out/bin/QuickScan"
> +    wrapProgram $out/bin/realTimeConfigQuickScan \

Wrappers would typically go to `fixupPhase`, for example using `postFixup`.
