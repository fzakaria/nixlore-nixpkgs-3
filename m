From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feynman: init at 0.5.92
Date: Thu, 26 Nov 2026 17:00:25 +0000
Message-ID: <593648.rc4711426441@nixpkgs.nixlore.dev>
In-Reply-To: <593648.patch.a3d6e530b920@nixpkgs.nixlore.dev>
References: <593648@nixpkgs.nixlore.dev> <593648.patch.a3d6e530b920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593648#discussion_r4711426441
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126170025.Oe0YQMcSgW9vVJd3BqGYbfs9hdS4ddXKA4FBvw8xZC0@z>

> diff --git a/pkgs/by-name/fe/feynman/package.nix b/pkgs/by-name/fe/feynman/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [
> +    writableTmpDirAsHomeHook
> +    versionCheckHook
> +  ];
> +  versionCheckKeepEnvironment = [ "HOME" ];
> +  versionCheckProgram = "${placeholder "out"}/bin/feynman";
> +  versionCheckProgramArg = "--version";

```suggestion
```
That's the default behavior.
