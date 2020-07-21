From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cataclysmDDA: add modding interface
Date: Tue, 21 Jul 2020 08:30:08 +0000
Message-ID: <84873.c661715301@nixpkgs.nixlore.dev>
In-Reply-To: <84873@nixpkgs.nixlore.dev>
References: <84873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84873#issuecomment-661715301
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svenkeidel Thanks for checking the document. I think `nix-build`'s `-A` flag accepts only attribute path, not expression. Try `nix-build -E 'with import <nixpkgs> {}; cataclysm-dda-git.withMods (mods: with mods; [ tileset.UndeadPeople ])'`
