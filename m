From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nix Mac OS X Sierra 10.12.4] mu-0.9.18 cannot install due to pmccabe-2.6 error
Date: Tue, 04 Apr 2017 20:59:53 +0000
Message-ID: <24636.c291630320@nixpkgs.nixlore.dev>
In-Reply-To: <24636@nixpkgs.nixlore.dev>
References: <24636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24636#issuecomment-291630320
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the `pmccabe` dependency is not used or at least optional, this builds fine without it. 
```nix
mu.override { pmccabe = null; }
```
