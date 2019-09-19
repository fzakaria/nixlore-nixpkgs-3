From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libressl: no static archives generated
Date: Thu, 19 Sep 2019 16:39:33 +0000
Message-ID: <69104.c533213095@nixpkgs.nixlore.dev>
In-Reply-To: <69104@nixpkgs.nixlore.dev>
References: <69104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69104#issuecomment-533213095
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The policy of Nixpkgs is generally to only build dynamic libraries of everything. This avoids getting all of the .a files in our runtime closures. In the past, we have gotten around this with custom "static" outputs, but this has its own issues, where things like pkgconfig won't find the right library. To get around those two issues, we now have ```pkgsStatic``` that is a fully static overlay. It can be used for both static libraries and executables. With (https://github.com/NixOS/nixpkgs/pull/69107), you can do:

```
nix build nixpkgs.pkgsStatic.libressl.out
```
