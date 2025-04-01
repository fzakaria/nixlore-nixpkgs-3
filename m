From: "yangm97" <yangm97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdb: Needs codesigning to work on darwin, which clashes with immutability
Date: Tue, 01 Apr 2025 18:27:19 +0000
Message-ID: <17406.c2770341264@nixpkgs.nixlore.dev>
In-Reply-To: <17406@nixpkgs.nixlore.dev>
References: <17406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17406#issuecomment-2770341264
X-GitHub-Login: yangm97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Et7f3 that would be an impure derivation, and would break when sharing derivations across macs.
An alternative solution would be to wrap the gdb binary in a script that copies, signs and launches gdb from elsewhere (maybe shove it into `$HOME/.bin`).
