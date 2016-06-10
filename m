From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP zathura: Enable synctex support
Date: Fri, 10 Jun 2016 13:27:05 +0000
Message-ID: <15984.c225181435@nixpkgs.nixlore.dev>
In-Reply-To: <15984@nixpkgs.nixlore.dev>
References: <15984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15984#issuecomment-225181435
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try to use `texlive.bin.core` as a build input, it contains this header.

EDIT: fixed derivation path
EDIT2: for the record: a very useful technique for solving "where does this header/library/whatever reside" is to do `find /nix/store -name X`. From store directory name you can then try to infer the actual derivation path (usually with some `grep`ping through nixpkgs). In my experience very often you would find what you need, even though there's of course chance that you don't have it installed.
