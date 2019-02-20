From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pygmentex: add tlType attribute; install latex style and demo
Date: Wed, 20 Feb 2019 12:17:31 +0000
Message-ID: <56063.c465550656@nixpkgs.nixlore.dev>
In-Reply-To: <56063@nixpkgs.nixlore.dev>
References: <56063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56063#issuecomment-465550656
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps you need to [...] put pygmentex.py into `$out/scripts/pygmentex/` like it is in `builtins.elemAt texlive.pygmentex.pkgs 0`.

With this change the script is installed into the `bin` dir of the texlive combined output. But it is not automatically wrapped by nixpkgs python machinery.

I am going to keep the script in `$out/bin` and making a symbolic link to it into `$out/scripts/pygmentex/`. This seems to work.
