From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsanity: init at 0.2.9
Date: Thu, 10 Jan 2019 10:02:01 +0000
Message-ID: <53733.rc246698191@nixpkgs.nixlore.dev>
In-Reply-To: <53733.rc246674665@nixpkgs.nixlore.dev>
References: <53733@nixpkgs.nixlore.dev> <53733.rc246674665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53733#discussion_r246698191
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgsanity/default.nix b/pkgs/development/python-modules/pgsanity/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "markdrago";
> +    repo = "pgsanity";
> +    sha256 = "1imdgzh0nyq43w41wr62wx25wg45fjz3azwybsla81lxxp4rlvjg";
> +    inherit rev;
> +  };
> +
> +  doCheck = false;

> it would be okay to do that, as most python module derivations have it disabled

That's not entirely true: `ls -l | wc -l` is 2235, so in fact the majority has the check phase enabled (`doCheck` is `true` by default when using `buildPythonPackage`, so I'm afraid that the `grep -v` check was a false-positive).

Let's see what happens if it's enabled and if there are issues that should be easy to fix (such as a missing `pytest` which is needed to run the tests).

As soon as the tests have more complex issues (usually related to networking or IO operations that break in a sandboxed build environment) you may want to try skipping some of the tests. But in the end it's absolutely ok to disable a check phase with too many errors, but please leave a comment then :)
