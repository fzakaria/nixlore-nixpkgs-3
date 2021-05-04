From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Relax code style checks in python testing driver's testScripts's
Date: Tue, 04 May 2021 11:53:08 +0000
Message-ID: <72964.c831883237@nixpkgs.nixlore.dev>
In-Reply-To: <72964@nixpkgs.nixlore.dev>
References: <72964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72964#issuecomment-831883237
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't conflate formatters and linters. I don't think anyone has a problem with a python linter. It's the formatter that does more harm than good in this case.

> state of advancement offers formatters [...] pre-commit [...] on save

Typically these are only capable of formatting a single language. They don't know the language used in string literals and such, and they can't easily call other formatters because the content of the literal may not be valid without running the program.
While it's not impossible to accomplish, it's just not that simple.
If someone wants to integrate formatters in such a way, that would be great, but let's not a hold our breath. After all, we use Nix to solve real problems, not for code to look nice and not to avoid trivial merge conflicts at any cost.

> The minimal change that would get us 80% there is a boolean to switch black off.
