From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lean4: bundle external kernels
Date: Fri, 27 Nov 2026 17:09:51 +0000
Message-ID: <591796.rc4722031619@nixpkgs.nixlore.dev>
In-Reply-To: <591796.rc4720746223@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev> <591796.rc4720746223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796#discussion_r4722031619
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127170951.H_8aX2WzHbE-0mMNhST9FCG9HNXtDqMsR_YV0o69610@z>

> diff --git a/pkgs/by-name/le/lean4lean/package.nix b/pkgs/by-name/le/lean4lean/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  isLibrary = false;
> +
> +  src = fetchFromGitHub {
> +    owner = "digama0";
> +    repo = "lean4lean";
> +    rev = "23fd0341e823a332ce5df21a1897c8afcbf34471";
> +    hash = "sha256-uxhqjvkFDP+LCtczFqiiTqFQPfA1Q+V/O6p6xr3F2QI=";

Initially I did this (with some patching like you say), but the latest ref on digama0's repo is specifically about Lean 4.36.0 compatibility so why not use that?
