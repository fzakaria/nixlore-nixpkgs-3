From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocamlPackages.re2 build fails
Date: Tue, 27 Feb 2018 14:08:12 +0000
Message-ID: <35701.c368889251@nixpkgs.nixlore.dev>
In-Reply-To: <35701@nixpkgs.nixlore.dev>
References: <35701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35701#issuecomment-368889251
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try
```
    patchPhase = ''
      sed -i 's/"\\\\" //' src/jbuild
    '';
```
my PR (https://github.com/NixOS/nixpkgs/pull/35439) with the fix (and a version bump) is waiting on https://github.com/NixOS/nixpkgs/pull/35418.
