From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [WIP] vscodium: init at 1.33.1
Date: Wed, 15 May 2019 16:57:59 +0000
Message-ID: <60423.rc284355953@nixpkgs.nixlore.dev>
In-Reply-To: <60423.patch.c549f3c89d51@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev> <60423.patch.c549f3c89d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423#discussion_r284355953
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -0,0 +1,61 @@
> [...]
> +  }.${system};
> +in
> +  callPackage ./generic.nix (args // rec {
> +
> +    version = "1.33.1";
> +    pname = "vscode";
> +
> +    # Same here, I have trouble getting isInsiders, and I don't understand its purpose since it is not used anywhere else in the repo

Need to keep `isInsiders`. I think it is being used as `vscode.override { isInsiders = true; }`.
