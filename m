From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Leading dot in repo name throwing illegal name error - fetchFromBitbucket, fetchFromGitHub, nix-prefetch-git
Date: Wed, 27 Jul 2016 07:33:23 +0000
Message-ID: <17291.c235508837@nixpkgs.nixlore.dev>
In-Reply-To: <17291@nixpkgs.nixlore.dev>
References: <17291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17291#issuecomment-235508837
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand, the issue is caused by fact derivation names can't start with `.`. Use `name` parameter to override derivation name:

``` nix
fetchFromBitbucket {
  name = "erlandsona-dotfiles";
  owner = "erlandsona";
  repo = ".dotfiles";
  rev = "6a7f45c3d5dd73d61f2c46eb4339ae1626d58e02";
  sha256 = "1234";
}
```
