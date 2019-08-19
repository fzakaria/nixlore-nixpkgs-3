From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.python-unshare: init at 0.2
Date: Mon, 19 Aug 2019 10:28:19 +0000
Message-ID: <66893.rc315141527@nixpkgs.nixlore.dev>
In-Reply-To: <66893.patch.1abd4781de1c@nixpkgs.nixlore.dev>
References: <66893@nixpkgs.nixlore.dev> <66893.patch.1abd4781de1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66893#discussion_r315141527
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-unshare/default.nix b/pkgs/development/python-modules/python-unshare/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, fetchFromGitHub
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-unshare";
> +  # pypi version doesn't support Python 3 and the package didn't update for a long time:
> +  # https://github.com/TheTincho/python-unshare/pull/8
> +  version = "2018-05-20";

If i remember correctly, the preferred practices is to prefix with unstable when it's not an official release
```suggestion
  version = "unstable-2018-05-20";
```
