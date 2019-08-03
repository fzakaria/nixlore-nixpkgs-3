From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to "determined the impact on package closure size"
Date: Sat, 03 Aug 2019 08:32:23 +0000
Message-ID: <51368.c517906393@nixpkgs.nixlore.dev>
In-Reply-To: <51368@nixpkgs.nixlore.dev>
References: <51368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51368#issuecomment-517906393
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried running it on the `result` symlink and that just gave me errors that didn't lead me to the correct conclusions.

The argument must be an installable. If you call it `result`, nix assumes it is a nixpkgs attribute and does not find it. If you call it `./result`, nixpkgs handles it as a path, thus correctly.

This important detail could indeed be mentioned in the docs.
