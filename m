From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] 1password: check binary code signature during build
Date: Tue, 26 Jun 2018 07:56:22 +0000
Message-ID: <42580.c400215929@nixpkgs.nixlore.dev>
In-Reply-To: <42580@nixpkgs.nixlore.dev>
References: <42580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42580#issuecomment-400215929
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not in this case, but in case of signed tarbals it would make sense to extend `fetchurl` to also allow checking for signatures, eg:

```nix
fetchurl {
  url = "....";
  sha256 = "....";
  public_key = ./1password.pub.key;
}
```
