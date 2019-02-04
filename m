From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: remove `res.` (next stage super)
Date: Mon, 04 Feb 2019 01:34:57 +0000
Message-ID: <55061.c460108869@nixpkgs.nixlore.dev>
In-Reply-To: <55061@nixpkgs.nixlore.dev>
References: <55061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55061#issuecomment-460108869
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes If I understand the issue correctly that commit has a pretty bogus workaround. A good rule for the "overrides and default assignment problem" is to make a `fooReal` which is overriden instead. So `pinentry_ncurses` could instead override `pinentryReal`, which is never flat-out replaced in any overlay.
