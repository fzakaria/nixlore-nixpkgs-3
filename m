From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-lsp: init at 6.2.1
Date: Sun, 14 Jul 2019 16:26:10 +0000
Message-ID: <64617.c511216435@nixpkgs.nixlore.dev>
In-Reply-To: <64617@nixpkgs.nixlore.dev>
References: <64617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64617#issuecomment-511216435
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @spacekookie. This expression looks good, could you give some pointers on how I should test its function?

It's functionality is pretty centered around kakoune. What this
requires is a config file, that can be found in the project repo [1],
and something to hook into it from your kakoune [2].

[1]: https://github.com/ul/kak-lsp/blob/master/kak-lsp.toml
[2]: https://github.com/ul/kak-lsp#usage

In the future, it might be interesting to build a module around
configuring the LSP or hooking it into the kakoune plugin system in
nixpkgs (that I haven't played around with yet). But just having the
software itself packaged is gonna be helpful to a bunch of people who
want to use it already.
