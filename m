From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc.static breaks gcc
Date: Fri, 17 Feb 2023 20:44:25 +0000
Message-ID: <59267.c1435246886@nixpkgs.nixlore.dev>
In-Reply-To: <59267@nixpkgs.nixlore.dev>
References: <59267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59267#issuecomment-1435246886
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
Almost three years later, I've encountered this issue. Here's one small additional detail: I noticed the above derivation works, but it doesn't if we swap `glibc` and `glibc.static` like so
```
in pkgs.stdenv.mkDerivation {
  // ...
  buildInputs = with pkgs; [ glibc.static glibc ];
  // ...
}```

Since it is recommended by the bot, I'm pinging @edolstra  and @Ma27
