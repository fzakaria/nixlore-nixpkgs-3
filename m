From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: support musl-native!
Date: Fri, 13 Jul 2018 17:26:42 +0000
Message-ID: <43369.c404899697@nixpkgs.nixlore.dev>
In-Reply-To: <43369@nixpkgs.nixlore.dev>
References: <43369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43369#issuecomment-404899697
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2:

1) You are setting crossSystem, for this you want 'localSystem' (hence "native", as opposed to "cross")

2) Recent nixpkgs make this easier to handle, if it's useful, via the 'pkgsMusl' at top-level (and, FWIW, `pkgsCross.*`).
So instead of `import <nixpkgs> { localSystem.config = "x86_64-unknown-linux-musl"; }` you can do `(import <nixpkgs> {}).pkgsMusl` which is much easier, more discoverable, and doesn't require a different expression to work on other CPU's like aarch64.  But you don't need to use it, I'm just very excited it's there and wanted to share :).
