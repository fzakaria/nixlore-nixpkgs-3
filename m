From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove ~/bin from NixOS path
Date: Mon, 07 May 2018 23:31:57 +0000
Message-ID: <40065.c387237932@nixpkgs.nixlore.dev>
In-Reply-To: <40065@nixpkgs.nixlore.dev>
References: <40065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40065#issuecomment-387237932
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone know the original reasoning for including it? I realize now that it's been there for quite a long time & may be worth keeping just for legacy purposes. It's a very nonstandard thing to have in PATH though. Even distros without user package management will not have it set globally by default.

I think occasionally other distros will also add ```$HOME/.local/bin``` to PATH. Would that be an acceptable alternative to ```$HOME/bin```? That would make sense to just put ```$HOME/.local``` into ```environment.profiles``` instead of appending to PATH like it is now.
