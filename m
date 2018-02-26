From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] racket: on darwin, use libiconv
Date: Mon, 26 Feb 2018 01:33:00 +0000
Message-ID: <35429.c368366034@nixpkgs.nixlore.dev>
In-Reply-To: <35429@nixpkgs.nixlore.dev>
References: <35429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35429#issuecomment-368366034
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 It seems to me that https://github.com/NixOS/nixpkgs/blob/3bae30289c15571d6257472b532b07b43a27b5ff/pkgs/os-specific/darwin/apple-sdk/framework-setup-hook.sh#L38-L42 , activated by https://github.com/NixOS/nixpkgs/blob/3bae30289c15571d6257472b532b07b43a27b5ff/pkgs/os-specific/darwin/apple-sdk/default.nix#L136-L137 , makes sandboxing impossible? Alternatively, sandboxing needs to be opened up to system CF?

Probably https://github.com/NixOS/nixpkgs/blob/3bae30289c15571d6257472b532b07b43a27b5ff/pkgs/os-specific/darwin/apple-sdk/framework-setup-hook.sh#L1-L4 can explain why my first attempt at solving #35452 segfaulted?
