From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: Symlink backwards-compabible `vscodium` executable
Date: Sun, 23 Jun 2019 11:56:00 +0000
Message-ID: <63522.rc296477938@nixpkgs.nixlore.dev>
In-Reply-To: <63522.patch.693480a64d8c@nixpkgs.nixlore.dev>
References: <63522@nixpkgs.nixlore.dev> <63522.patch.693480a64d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63522#discussion_r296477938
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
> @@ -33,6 +33,11 @@ in
>  
>      sourceRoot = ".";
>  
> +    postInstall = ''
> +      # Install legacy support:
> +      ln -s $out/bin/${executableName} $out/bin/vscodium

Could you explain why we need a backwards-compatible symlink? Do upstream or other linux distributions provide such a symlink?
