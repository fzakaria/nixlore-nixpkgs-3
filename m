From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: checkMeta works in strange ways?
Date: Tue, 12 Jun 2018 01:07:32 +0000
Message-ID: <37350.c396433506@nixpkgs.nixlore.dev>
In-Reply-To: <37350@nixpkgs.nixlore.dev>
References: <37350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37350#issuecomment-396433506
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calling nix-env with `-q` option causes nix-env to ignore evaluation failures.

It's a known bug in nix-env (NixOS/nix#1963) and I made a fix for it a while before that issue was even generally acknowledged to exist (NixOS/nix#1771). Today nixpkgs uses `.meta.available` (previously `.meta.evaluates`, that PR still uses the old name) a whole bunch, can we merge NixOS/nix#1771 yet?
