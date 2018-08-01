From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Wed, 01 Aug 2018 22:30:57 +0000
Message-ID: <44217.c409746252@nixpkgs.nixlore.dev>
In-Reply-To: <44217@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#issuecomment-409746252
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay that took a lot of effort to track down, but the jedi thing is that nixpkgs has too new of a version of jedi for this version of gnome-builder. It should be fixed when gnome-builder 3.30 is released, as far as I can tell. Also, that version of gnome-builder will print the actual exception in addition to the "jedi not found" message, which would have made troubleshooting this a whole lot easier.

We could just disable building the jedi plugin with a comment that it can be re-enabled in 3.30, if you like?

(I also fixed the whitespace, thanks for pointing that out.)
