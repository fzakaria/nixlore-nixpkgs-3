From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcp: init at 0.9.2
Date: Fri, 04 Apr 2025 20:17:07 +0000
Message-ID: <361923.rc2029388094@nixpkgs.nixlore.dev>
In-Reply-To: <361923.patch.1cc0193e74a4@nixpkgs.nixlore.dev>
References: <361923@nixpkgs.nixlore.dev> <361923.patch.1cc0193e74a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361923#discussion_r2029388094
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250404201707.VsVtbcLIY1goSDq0f5Tt5nY4PgoxiIgkTRDGfMEcfeA@z>

> diff --git a/pkgs/by-name/qc/qcp/package.nix b/pkgs/by-name/qc/qcp/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  checkFlags = [
> +    # SSH home directory tests will not work in nix sandbox
> +    "--skip=config::ssh::includes::test::home_dir"
> +  ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "--version";

not necessary because versionCheck uses --version by default, but you can keep it if you want.
```suggestion
```
