From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [WIP] vscodium: init at 1.33.1
Date: Wed, 15 May 2019 14:56:39 +0000
Message-ID: <60423.rc284300387@nixpkgs.nixlore.dev>
In-Reply-To: <60423.rc284266220@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev> <60423.rc284266220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423#discussion_r284300387
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -0,0 +1,62 @@
> [...]
> +    "i686-linux" = "linux-ia32";
> +    "x86_64-linux" = "linux-x64";
> +    "x86_64-darwin" = "darwin";
> +  }.${system};
> +
> +  archive_fmt = if system == "x86_64-darwin" then "zip" else "tar.gz";
> +
> +  inherit (stdenv.hostPlatform) system;

Yes. Can drop `rec` probably.
