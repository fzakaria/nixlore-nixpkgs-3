From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: do not set ZSH prompt to the 'walters' style
Date: Mon, 23 Apr 2018 20:48:52 +0000
Message-ID: <38535.c383717806@nixpkgs.nixlore.dev>
In-Reply-To: <38535@nixpkgs.nixlore.dev>
References: <38535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38535#issuecomment-383717806
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the option should probably be `types.str` instead of `types.lines`

That's orthogonal, but, yes, that would be a better type for that option.

As to the prompt, after some testing, I'd strongly prefer zsh to fix the walters prompt. It was a default nobody complained for >5 years, it works with any tty, and the default prompt is still unusable. But I'm ok with switching to another minimalistic "user@host"-style non-broken prompt from the default zsh distribution if it does the job of working well over serial ttys. If it would also show return codes then things would be perfect.
