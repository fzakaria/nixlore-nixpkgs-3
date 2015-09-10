From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccl-1.10 has a wrong hash
Date: Thu, 10 Sep 2015 13:20:09 +0000
Message-ID: <9746.c139232042@nixpkgs.nixlore.dev>
In-Reply-To: <9746@nixpkgs.nixlore.dev>
References: <9746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9746#issuecomment-139232042
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe, i don't know

this works for me:

  ccl = pkgs.stdenv.lib.overrideDerivation pkgs.ccl (oldAttrs : {
    src = pkgs.fetchsvn {
      url = http://svn.clozure.com/publicsvn/openmcl/release/1.10/linuxx86/ccl;
      rev = oldAttrs.revision;
      sha256 = "04p77n18cw0bc8i66mp2vfrhlliahrx66lm004a3nw3h0mdk0gd8";
    };
  });
