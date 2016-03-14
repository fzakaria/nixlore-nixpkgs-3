From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix ntfy
Date: Mon, 14 Mar 2016 15:28:23 +0000
Message-ID: <13894.c196368375@nixpkgs.nixlore.dev>
In-Reply-To: <13894@nixpkgs.nixlore.dev>
References: <13894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13894#issuecomment-196368375
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hydra build I linked is more recent than what you're referring to. I also reproduced the error on my machine. Not sure what's going on. It's pretty clear that ntfy does try to download stuff during the build, however, which will fail in a sandboxed environment.

EDIT: Note that travis does not do sandboxed builds (afaik); and passing `build-use-sandbox` to nix-build might not actually cause sandboxed builds (I vaguely remember reading this somewhere, anyway, never looked into it).
EDIT 2: ah, @globin gave a proper answer just as I hit the button :)
