From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayward: init at 26.10.0-beta.5
Date: Tue, 29 Dec 2026 14:20:21 +0000
Message-ID: <608924.rc5086882216@nixpkgs.nixlore.dev>
In-Reply-To: <608924.patch.7d83d7a2b729@nixpkgs.nixlore.dev>
References: <608924@nixpkgs.nixlore.dev> <608924.patch.7d83d7a2b729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608924#discussion_r5086882216
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229142021.3j9fVhHYoWwxsei6St-zcS6k9DJKnt8hGyCi4Y_mib4@z>

> diff --git a/pkgs/by-name/sw/swayward/package.nix b/pkgs/by-name/sw/swayward/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +  };
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "-V";
> +  doInstallCheck = true;
> +
> +  passthru = {
> +    providedSessions = [ "swayward" ];

you don't use this variable. What is it for?
