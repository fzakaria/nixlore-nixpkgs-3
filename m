From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elm: add the platform and helpful scripts
Date: Sun, 16 Aug 2015 18:01:29 +0000
Message-ID: <9233.c131596192@nixpkgs.nixlore.dev>
In-Reply-To: <9233@nixpkgs.nixlore.dev>
References: <9233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9233#issuecomment-131596192
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I believe there was a misunderstanding (correct me if I'm wrong!) -- Elm platform consists only of
- elm-make
- elm-package
- elm-repl
- elm-compiler
- elm-reactor
- Elm (deprecated)
- elm-get (deprecated, too)
- elm-server (deprecated)

Other packages are not in the platform (nor in my PR) and their authors still release them on Hackage.

EDIT: I've looked though now-broken package list. Those packages do depend on `elm-compiler` and while we don't know what to do with them we may want to leave them as broken:
- elm-yesod
- elm-build-lib
  
  Also added deprecated platform packages to the list above.
