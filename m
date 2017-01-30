From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siji: init at 2016-05-14
Date: Mon, 30 Jan 2017 10:15:56 +0000
Message-ID: <22283.rc98410327@nixpkgs.nixlore.dev>
In-Reply-To: <22283.rc98371361@nixpkgs.nixlore.dev>
References: <22283@nixpkgs.nixlore.dev> <22283.rc98371361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22283#discussion_r98410327
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/siji/default.nix b/pkgs/data/fonts/siji/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchgit }:
> +
> +stdenv.mkDerivation rec {
> +  name = "siji-${date}";
> +  date = "2016-05-14";
> +
> +  src = fetchgit {

I believe fetchFromGitHub only downloads less when there's a release available, which is not the case here:

```nix
  fetchFromGitHub = {
    owner, repo, rev, name ? "${repo}-${rev}-src",
    fetchSubmodules ? false,
    ... # For hash agility
  }@args:
  let
    baseUrl = "https://github.com/${owner}/${repo}";
    passthruAttrs = removeAttrs args [ "owner" "repo" "rev" "fetchSubmodules" ];
  in if fetchSubmodules then
    fetchgit ({
      inherit name rev fetchSubmodules;
      url = "${baseUrl}.git";
    } // passthruAttrs)
  else
    # We prefer fetchzip in cases we don't need submodules as the hash
    # is more stable in that case.
    fetchzip ({
      inherit name;
      url = "${baseUrl}/archive/${rev}.tar.gz";
      meta.homepage = "${baseUrl}/";
    } // passthruAttrs) // { inherit rev; };
```
