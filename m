From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: restart doesn't work
Date: Fri, 19 May 2017 09:13:19 +0000
Message-ID: <25832.c302651780@nixpkgs.nixlore.dev>
In-Reply-To: <25832@nixpkgs.nixlore.dev>
References: <25832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25832#issuecomment-302651780
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this boils down to:

1. At some point we have broken argv[0] patching for qutebrowser -- from `qutebrowser` it becase `.qutebrowser-wrapped`;
2. qutebrowser uses heuristic to determine how to restart itself (see link from @The-Compiler). When it detects that application name is `qutebrowser` it just uses its own `argv[0]` (which is what we want);
3. When the name is strange-looking it instead runs basically `python -m qutebrowser`, bypassing our patching that adds necessary paths.

The solution here is to make sure we set proper `argv[0]` -- I'll look at this later.

@The-Compiler I think the heuristic you use currently is good enough -- it's rather us having a complex and flaky solution for isolating Python apps (which involves patching them). It's difficult to make better; @FRidh has some ideas about this (we can build `virtualenv`-like environments and use `PYTHONHOME` instead of patching library paths to applications).
