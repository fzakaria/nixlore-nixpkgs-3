From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing Darwin packages
Date: Thu, 02 Mar 2017 00:24:18 +0000
Message-ID: <18067.c283516258@nixpkgs.nixlore.dev>
In-Reply-To: <18067@nixpkgs.nixlore.dev>
References: <18067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18067#issuecomment-283516258
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`p7zip` works for me with 0d936b03668cf0d9cd68b9a1bda72b14c59be407 and the following, since `libuv` is acting up on my machine again:

```nix
{
 nixpkgs.config.packageOverrides = pkgs: rec {
    libuv = pkgs.lib.overrideDerivation pkgs.libuv (p: { doCheck = false; });
  };
}
```
