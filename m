From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add a function to filter sources by regular expressions.
Date: Sat, 18 Feb 2017 17:49:44 +0000
Message-ID: <22912.c280862416@nixpkgs.nixlore.dev>
In-Reply-To: <22912@nixpkgs.nixlore.dev>
References: <22912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22912#issuecomment-280862416
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build pkgs/top-level/release.nix -A lib-tests` does *something* but it always succeeds, even if I intentionally break a test.

Even with parenthesis I can write `)|(` . It's unlikely but I don't feel we need to introduce a potentially unsound behaviour when the number of regexes is usually pretty small, and we always have the escape hatch of introducing a builtin.
