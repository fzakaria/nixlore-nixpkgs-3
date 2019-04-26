From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: disable tests on darwin
Date: Fri, 26 Apr 2019 13:55:44 +0000
Message-ID: <60193.c487065805@nixpkgs.nixlore.dev>
In-Reply-To: <60193@nixpkgs.nixlore.dev>
References: <60193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60193#issuecomment-487065805
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried with:
```
  preCheck = lib.optionalString stdenv.isDarwin ''
    export PINENTRY_USER_DATA="USE_CURSES=1"
  '';
```
but unfortunately still times out
