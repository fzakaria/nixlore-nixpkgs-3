From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre fails to run (html5lib related)
Date: Thu, 29 Dec 2016 22:04:19 +0000
Message-ID: <21504.c269700703@nixpkgs.nixlore.dev>
In-Reply-To: <21504@nixpkgs.nixlore.dev>
References: <21504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21504#issuecomment-269700703
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would appear that calibre is built to run against (and by default carries a local copy of) a 0.999999-dev version of html5lib.  That is, unfortunately, pretty old; I don't know how reasonable it is to try and patch calibre to work against the newer release.  For the moment, I've altered the derivation locally to use the locally-included copy.
