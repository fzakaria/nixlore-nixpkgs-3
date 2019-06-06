From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: fix + add multinomials 1.3 + coqeal 1.0.0
Date: Thu, 06 Jun 2019 08:30:24 +0000
Message-ID: <62718.c499400682@nixpkgs.nixlore.dev>
In-Reply-To: <62718@nixpkgs.nixlore.dev>
References: <62718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62718#issuecomment-499400682
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CoqEAL does not build with Coq 8.7 or 8.9, e.g.:

 builder for '/nix/store/n57zd4031f9y3xkjfcxz122m938hhaha-coq8.8-mathcomp-1.9.0-coqeal-1.0.0.drv' failed with exit code 2; last 10 log lines:
  COQC refinements/refinements.v
  COQC refinements/pos.v
  COQC refinements/binnat.v
  File "./refinements/binnat.v", line 379, characters 0-4:
  Error: Attempt to save an incomplete proof (in proof Rnat_ltE)
  make[2]: *** [Makefile.coq:657: refinements/binnat.vo] Error 1
  make[1]: *** [Makefile.coq:318: all] Error 2
  make[1]: Leaving directory '/build/source'
  make: *** [Makefile.common:67: this-build] Error 2

About naming, something looks wrong: it is OK to have different versions of a library for different versions of Coq. But for a given version of Coq, one version of the library should be enough. Otherwise you are bound to have to deal with an exponential mess.
