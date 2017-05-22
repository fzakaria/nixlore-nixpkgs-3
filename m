From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab service: fix preStart script
Date: Mon, 22 May 2017 20:32:31 +0000
Message-ID: <26000.c303212120@nixpkgs.nixlore.dev>
In-Reply-To: <26000@nixpkgs.nixlore.dev>
References: <26000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26000#issuecomment-303212120
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not that it's too important, but I'm curious how this fixes anything? `[ "x" = "y" ]` is perfectly valid (a single `=` is the string equality operator understood by `test`), whereas `[ "x" == "y" ]` seems to be a bashism (breaks on ash and zsh).
