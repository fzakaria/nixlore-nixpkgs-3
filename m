From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtags: link to libclang.dylib at absolute path on darwin
Date: Wed, 17 May 2017 20:46:36 +0000
Message-ID: <25309.c302226672@nixpkgs.nixlore.dev>
In-Reply-To: <25309@nixpkgs.nixlore.dev>
References: <25309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25309#issuecomment-302226672
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer the `fixDarwinDylibNames` needs to run on clang to fix the library id there.

This commit https://github.com/LnL7/nixpkgs/commit/972631c83c1d1c21b267a17d1909cf033fad2e4e fixes the issue, but the clang builds keep timing out  😕 http://hydra.nixos.org/eval/1358432. I would prefer to make sure everything looks good before pushing that to staging.
