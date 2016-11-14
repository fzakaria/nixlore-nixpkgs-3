From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: init 2.2
Date: Mon, 14 Nov 2016 21:50:00 +0000
Message-ID: <20408.c260473963@nixpkgs.nixlore.dev>
In-Reply-To: <20408@nixpkgs.nixlore.dev>
References: <20408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20408#issuecomment-260473963
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, @jbedo, `fetchFromGitHub` is in fact preferred and does the same thing:

``` nix
let # fix syntax highlight
  fetchFromGitHub = {
    owner, repo, rev, name ? "${repo}-${rev}-src",
    ... # For hash agility
  }@args: fetchzip ({
    inherit name;
    url = "https://github.com/${owner}/${repo}/archive/${rev}.tar.gz";
    meta.homepage = "https://github.com/${owner}/${repo}/";
  } // removeAttrs args [ "owner" "repo" "rev" ]) // { inherit rev; };
```
