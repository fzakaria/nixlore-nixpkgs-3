From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: 0.2.1 -> 0.3.0
Date: Mon, 25 Nov 2019 10:15:44 +0000
Message-ID: <73873.c558086193@nixpkgs.nixlore.dev>
In-Reply-To: <73873@nixpkgs.nixlore.dev>
References: <73873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73873#issuecomment-558086193
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the delay. I believe this is now ready to merge. 

Rebased on master and made the following changes:

- build with `notmuch` support
- substitute `@SHAREDIR@` in `aerc.conf` for the `template-dirs` key
 - place `ncurses` instead of `ncurses.dev` in `PATH` (`aerc` would otherwise panic at runtime as it could not find `infocmp`)
