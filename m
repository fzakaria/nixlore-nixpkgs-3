From: "ibor" <ibor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.XML cannot find xml2-config
Date: Thu, 03 Nov 2016 07:07:26 +0000
Message-ID: <20105.c258075710@nixpkgs.nixlore.dev>
In-Reply-To: <20105@nixpkgs.nixlore.dev>
References: <20105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20105#issuecomment-258075710
X-GitHub-Login: ibor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a note, overriding nativeBuildInputs (or buildInputs) to include pkgs.libxml2 (without .dev) does not help.

`myXML = pkgs.stdenv.lib.overrideDerivation pkgs.rPackages.XML (oldAttrs: { nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ pkgs.libxml2 ]; });`
