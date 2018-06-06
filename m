From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing nixos.tests.keymap.dvp test blocks channel update
Date: Wed, 06 Jun 2018 17:11:44 +0000
Message-ID: <41538.c395144567@nixpkgs.nixlore.dev>
In-Reply-To: <41538@nixpkgs.nixlore.dev>
References: <41538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41538#issuecomment-395144567
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig sorry I forgot to notify you.
The tests were changed because, at that time, the tests doing one keypress after another were frequently failing under high load so the channel was blocked - pretty much the same situation as it appears now. The move to doing all keypresses in one go seemed to improve the situation for about a month - there were still failures but less frequently than before.
Then things got worse again recently. Don't know why, could be all kinds of factors.

Anyway, I think going back to the previous strategy is unlikely to fix this, so we'll have to find another way. As a temporary fix I will make the keymap tests non-blocking until we have a reliable solution.
