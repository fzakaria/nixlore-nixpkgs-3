From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Sun, 09 Sep 2018 07:23:24 +0000
Message-ID: <38991.c419696293@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-419696293
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try `config.glibc.installLocales = true` but that means full rebuild. You could also install (`nix-env -i` or `nix-build` with `-o`) `glibcLocales` and put the resulting profile or symlink path into the variable. The variable is Nix-only anyway. I would hope that glibc locale format will stay the same longer than it would take the underlying distribution to catch up…
