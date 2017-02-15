From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] QOwnNotes: init at 17.03.08
Date: Wed, 15 Feb 2017 18:56:27 +0000
Message-ID: <22836.c280103749@nixpkgs.nixlore.dev>
In-Reply-To: <22836@nixpkgs.nixlore.dev>
References: <22836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22836#issuecomment-280103749
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That happens because /nix/var/nix/profiles/default/bin/ holds an older Qt version.

Unfortunately, we cannot support installing Qt libraries into system and user profiles. However, using `wrapQtProgram` will eliminate this error by ensuring that your program always finds the correct version first.
