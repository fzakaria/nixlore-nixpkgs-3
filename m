From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: remove souper-2017-03-23
Date: Wed, 15 May 2019 00:17:23 +0000
Message-ID: <61509.c492456778@nixpkgs.nixlore.dev>
In-Reply-To: <61509@nixpkgs.nixlore.dev>
References: <61509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61509#issuecomment-492456778
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could even have
```nix
{
  foo = throw "foo has been removed due to it being outdated, " +
    "if you wish to have it anyways, " +
    "use nixpkgs version <rev> where this package is still available";
}
```
(where <rev> is the last nixpkgs commit that has a successfully cached build of the package)
