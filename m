From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add --ext option to nix-prefetch-zip
Date: Mon, 20 Jul 2015 12:34:46 +0000
Message-ID: <8576.c122870505@nixpkgs.nixlore.dev>
In-Reply-To: <8576@nixpkgs.nixlore.dev>
References: <8576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8576#issuecomment-122870505
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so I now remember what the issue was. I was trying to emulate fetchFromGitHub:

``` nix
  fetchFromGitHub = { owner, repo, rev, sha256, name ? "${repo}-${rev}-src" }: fetchzip {
    inherit name sha256;
    url = "https://github.com/${owner}/${repo}/archive/${rev}.tar.gz";
    meta.homepage = "https://github.com/${owner}/${repo}/";
  };
```

The issue was that if you nix-prefetch-zip a zip file while overriding the name to something that does not contain the extension (as is done in fetchFromGitHub), then the shell script does not know which tool to use to unzip/untar/unrar/etc.

Hence my small change enable the user to remove the extension AFTER the script has figured out which tool to use to unzip.
