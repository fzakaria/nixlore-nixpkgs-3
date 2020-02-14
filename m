From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.bump2version: init at 1.0.0
Date: Fri, 14 Feb 2020 06:48:13 +0000
Message-ID: <80053.rc379272913@nixpkgs.nixlore.dev>
In-Reply-To: <80053.patch.852320010f72@nixpkgs.nixlore.dev>
References: <80053@nixpkgs.nixlore.dev> <80053.patch.852320010f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80053#discussion_r379272913
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/bump2version/default.nix b/pkgs/applications/version-management/git-and-tools/bump2version/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "bump2version";
> +  version = "1.0.0";
> +  disabled = isPy27;
> +
> +  src = builtins.fetchGit {
> +    url = "https://github.com/c4urself/${pname}.git";
> +    ref = "refs/tags/v${version}";
> +  };

```
src = fetchFromGitHub {
  owner = "c4urself";
  repo = pname;
  rev = "v${version";
  sha256 = "..";
```
also, a sha256 is mandatory when submitting to nixpkgs (for FOSS).
