From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seth: init at 0.5.0
Date: Fri, 12 May 2017 14:28:02 +0000
Message-ID: <25736.rc116243903@nixpkgs.nixlore.dev>
In-Reply-To: <25736.patch.ff3baddbd57b@nixpkgs.nixlore.dev>
References: <25736@nixpkgs.nixlore.dev> <25736.patch.ff3baddbd57b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25736#discussion_r116243903
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/seth.nix b/pkgs/applications/altcoins/seth.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "dapphub";
> +    repo = "seth";
> +    rev = "v${version}";
> +    sha256 = "0bgygvilhbabb0y9pv9cn8cx7cj513w9is4vh6v69h2czknrjmgz";
> +  };
> +
> +  buildInputs = [makeWrapper];

makeWrapper should be a nativeBuildInput
