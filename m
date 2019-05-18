From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-repo-updater: init at 0.5
Date: Sat, 18 May 2019 13:10:58 +0000
Message-ID: <61266.rc285341915@nixpkgs.nixlore.dev>
In-Reply-To: <61266.patch.329731f231e1@nixpkgs.nixlore.dev>
References: <61266@nixpkgs.nixlore.dev> <61266.patch.329731f231e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61266#discussion_r285341915
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-repo-updater/default.nix b/pkgs/development/tools/git-repo-updater/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "11ilz9i2yxrbipyjzpfkj7drx9wkrn3phvd1a60jivphbqdldpgf";
> +  };
> +
> +  propagatedBuildInputs = with python37Packages; [ colorama gitdb2 GitPython smmap2 ];
> +
> +  meta = with lib; {
> +    description = "Easily update multiple Git repositories at once";
> +    homepage = https://github.com/earwig/git-repo-updater;

Hint: We're probably going to deprecate unquoted URL syntax when RFC 45 is approved.
```suggestion
    homepage = "https://github.com/earwig/git-repo-updater";
```
