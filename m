From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: build info manual
Date: Sun, 28 Feb 2016 10:54:10 +0000
Message-ID: <13527.c189839172@nixpkgs.nixlore.dev>
In-Reply-To: <13527@nixpkgs.nixlore.dev>
References: <13527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13527#issuecomment-189839172
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not put the info stuff in a separate output and enable it unconditionally? I.e.

```
outputs = [ "out" "info" ];
buildInputs = [ ncurses texinfo ] ++ optional enableNls gettext;
```
