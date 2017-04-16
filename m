From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.22.1 -> 0.23.0
Date: Sun, 16 Apr 2017 12:58:23 +0000
Message-ID: <24939.c294350521@nixpkgs.nixlore.dev>
In-Reply-To: <24939@nixpkgs.nixlore.dev>
References: <24939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24939#issuecomment-294350521
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually maybe it's just that rust isn't built for darwin on Hydra?

Anyway, cc maintainer @Ralith .

While looking at this:

Should 'bindgen' be wrapped to set LIBCLANG_PATH if not already set? Not sure what makes the most sense here.  Without this the resulting 'bindgen' binary can't be executed (even trying "bindgen --help").

Looks like the current version (0.22.1) has this problem, but not the version in 17.03 (0.19.1).
