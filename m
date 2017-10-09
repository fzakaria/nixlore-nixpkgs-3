From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcron systab not loaded
Date: Mon, 09 Oct 2017 21:55:22 +0000
Message-ID: <25072.c335301277@nixpkgs.nixlore.dev>
In-Reply-To: <25072@nixpkgs.nixlore.dev>
References: <25072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25072#issuecomment-335301277
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was hitting this issue due to the nix store being auto-optimized and thus using hard links for the systab: fcron refuses to open the file if it has a hard link, apparently for security reasons. (apart from the syntax error that arose during minification of the example, thanks for the feedback!)

See https://github.com/NixOS/nixpkgs/pull/30261 for a possible fix :)
