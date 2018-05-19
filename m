From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xsslock: add module
Date: Sat, 19 May 2018 22:52:52 +0000
Message-ID: <40619.c390437845@nixpkgs.nixlore.dev>
In-Reply-To: <40619@nixpkgs.nixlore.dev>
References: <40619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40619#issuecomment-390437845
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce the error locally even under high load but the sequence of logged events is pretty much the same as on hydra. I guess it's a timing problem:  xlock activation is delayed a little.
If my guess is correct, this will be fixed by changing the last line to
` $machine->waitUntilSucceeds("pgrep xlock");` 
It's pretty much trial and error with these hydra-only failures.
