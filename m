From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combine: Allow specification of dependencies
Date: Sat, 21 Nov 2020 15:38:43 +0000
Message-ID: <56840.c731595315@nixpkgs.nixlore.dev>
In-Reply-To: <56840@nixpkgs.nixlore.dev>
References: <56840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56840#issuecomment-731595315
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could one not download all packages, and search for `\usepackage`, `\RequirePackage` and `\ProvidesPackage` to build up a tree of tex-dependencies? I suppose one will miss some in case aliases are used.

I suppose that could work. However, there are dependencies that are optional. AFAIK upstream's policy regarding those was to not install and to not specify those. Also, from what I understand, `tectonic` is downloading missing packages on the fly as it compiles the documents. This is not the Nix way, but I thought I would mention.
