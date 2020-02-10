From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libtasn1 bump to 4.16.0 broke darwin build, blocks nixpkgs-unstable
Date: Mon, 10 Feb 2020 17:53:11 +0000
Message-ID: <79749.c584248843@nixpkgs.nixlore.dev>
In-Reply-To: <79749@nixpkgs.nixlore.dev>
References: <79749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79749#issuecomment-584248843
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During testing the library isn't found.  As a stop-gap it should work to `doCheck = !stdenv.isDarwin;` but perhaps some of the Darwin maintainers know a simple better way (twiddling `DYLD_LIBRARY_PATH` might suffice AFAIK).
