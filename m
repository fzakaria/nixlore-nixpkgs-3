From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: 2.9 -> 2.9.1
Date: Tue, 15 Jan 2019 06:18:28 +0000
Message-ID: <52524.c454279511@nixpkgs.nixlore.dev>
In-Reply-To: <52524@nixpkgs.nixlore.dev>
References: <52524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52524#issuecomment-454279511
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks texlive?

@GrahamcOfBorg build texlive.bin.core


EDIT: and php? :( :(

EDIT2: b179338bf78965510a5869e11eb6e371c53da45a

I suggest something like the above commit--restoring the `postInstall` and adding `--enable-freetype-config` to `configureFlags`.  Or revert entirely until this PR fixes the fallout.
