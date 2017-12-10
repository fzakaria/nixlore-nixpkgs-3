From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something happened to some part of font rendering on 17.09
Date: Sun, 10 Dec 2017 17:25:06 +0000
Message-ID: <31294.c350563869@nixpkgs.nixlore.dev>
In-Reply-To: <31294@nixpkgs.nixlore.dev>
References: <31294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31294#issuecomment-350563869
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since #31835 iosevka is built from source which results in .ttf files, they provide only Iosevka, not Iosevka Term.

The font build is completely customizable now, so we can add an Iosevka Term derivation, too. It would be a little tricky to build both in the same derivation because that would involve multiple `configure -> build -> install` cycles.
