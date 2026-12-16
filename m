From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zasper: init at 2.3.1
Date: Wed, 16 Dec 2026 16:22:47 +0000
Message-ID: <598685.rc4949278222@nixpkgs.nixlore.dev>
In-Reply-To: <598685.rc4947988661@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev> <598685.rc4947988661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685#discussion_r4949278222
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216162247.TmEvzrHbHdRKTDhtyNHGk5gi6yPr0JxuLFDP7RW7uYY@z>

> diff --git a/pkgs/by-name/za/zasper/package.nix b/pkgs/by-name/za/zasper/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +
> +  passthru = {
> +    inherit (finalAttrs) ui;

Ok. It's a little bit confusing, because you inherit the ui, but it doesn't seem to be used through passthru. Please add a commentary to the code at this point. A little summary of what you've tolt me, not more. That should be enough.
