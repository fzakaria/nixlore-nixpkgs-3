From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libsigsegv tests fail with recent kernels
Date: Thu, 05 Feb 2015 15:17:03 +0000
Message-ID: <6028.c73062689@nixpkgs.nixlore.dev>
In-Reply-To: <6028@nixpkgs.nixlore.dev>
References: <6028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6028#issuecomment-73062689
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can also confirm that this is an issue for unstable, both for 3.18.3 and 3.14.29.
working around it temporarily with:
packageOverrides = pkgs: rec {
  libsigsegv = pkgs.stdenv.lib.overrideDerivation pkgs.libsigsegv (oldAttrs : {
    doCheck = false;
  }));
};
