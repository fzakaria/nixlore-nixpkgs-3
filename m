From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-repo-updater: init at 0.5
Date: Sat, 18 May 2019 16:30:08 +0000
Message-ID: <61266.rc285348087@nixpkgs.nixlore.dev>
In-Reply-To: <61266.rc285341946@nixpkgs.nixlore.dev>
References: <61266@nixpkgs.nixlore.dev> <61266.rc285341946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61266#discussion_r285348087
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-repo-updater/default.nix b/pkgs/development/tools/git-repo-updater/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "0.5";
> +
> +  src = python37Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "11ilz9i2yxrbipyjzpfkj7drx9wkrn3phvd1a60jivphbqdldpgf";
> +  };
> +
> +  propagatedBuildInputs = with python37Packages; [ colorama gitdb2 GitPython smmap2 ];

Hmm, you’re right. The [Homebrew formula](https://github.com/Homebrew/homebrew-core/blob/master/Formula/gitup.rb) calls for these but the application seems to run fine without them. gitdb2 is a transitive dependency (of GitPython); I’m not sure about smmap2.
