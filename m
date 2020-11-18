From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Wed, 18 Nov 2020 19:20:41 +0000
Message-ID: <64319.rc526357611@nixpkgs.nixlore.dev>
In-Reply-To: <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r526357611
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +      # tries to use refs/tags/cling-patches-rrelease_50
> +      rev = "354b25b5d915ff3b1946479ad07f3f2768ea1621";
> +      branchName = "cling-patches";
> +      sha256 = "0q8q2nnvjx3v59ng0q3qqqhzmzf4pmfqqiy3rz1f3drx5w3lgyjg";
> +    };
> +
> +    clingSrc = fetchgit {
> +      url = "https://github.com/root-project/cling.git";

```suggestion
      url = "http://root.cern/git/cling.git";
```
Or use `fetchFromGitHub`
