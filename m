From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcp: init at 0.9.2
Date: Tue, 25 Mar 2025 05:45:35 +0000
Message-ID: <361923.rc2011351751@nixpkgs.nixlore.dev>
In-Reply-To: <361923.patch.1cc0193e74a4@nixpkgs.nixlore.dev>
References: <361923@nixpkgs.nixlore.dev> <361923.patch.1cc0193e74a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361923#discussion_r2011351751
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250325054535.BlDdkVK5TOfiqsYkzYwH9YRmOGyJICcjMEqFtmqI_QY@z>

> diff --git a/pkgs/by-name/qc/qcp/package.nix b/pkgs/by-name/qc/qcp/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  postInstall = ''
> +    install -Dm644 $src/misc/qcp.1 $out/share/man/man1/qcp.1
> +    install -Dm644 $src/misc/qcp_config.5 $out/share/man/man5/qcp_config.5
> +    install -Dm644 $src/misc/20-qcp.conf $out/etc/sysctl.d/20-qcp.conf
> +    install -Dm644 $src/misc/qcp.conf $out/etc/qcp.conf
> +    install -Dm644 $src/README.md $out/share/doc/qcp/README.md
> +    install -Dm644 $src/LICENSE $out/share/doc/qcp/LICENSE

I don't see any reason to include README and LICENSE in $out
```suggestion
```
