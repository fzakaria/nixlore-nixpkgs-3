From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux "crashes???" when konsole tab is closed
Date: Sat, 24 Feb 2018 01:10:23 +0000
Message-ID: <35415.c368183235@nixpkgs.nixlore.dev>
In-Reply-To: <35415@nixpkgs.nixlore.dev>
References: <35415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35415#issuecomment-368183235
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 ah no, this is a different problem. You need lingering enabled in logind, otherwise tmux get killed once, you close your ssh connnection, because your logind seat gets deallocated: https://github.com/NixOS/nixpkgs/issues/29234#issuecomment-340230209
