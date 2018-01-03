From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibPreFixupPhase is not run when glib appears after hicolor_icon_theme in dependences
Date: Wed, 03 Jan 2018 19:49:32 +0000
Message-ID: <33388.c355108770@nixpkgs.nixlore.dev>
In-Reply-To: <33388@nixpkgs.nixlore.dev>
References: <33388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33388#issuecomment-355108770
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Searching the `nixpkgs` repository shows that nothing sets a phase list variable using the array notation `var+=(value)`.

Changing the `glib` setup hook to use the same style used in the `hicolor_icon_theme` setup hook fixes the issue for me.
``` bash
preFixupPhases="$preFixupPhases glibPreFixupPhase"
```
