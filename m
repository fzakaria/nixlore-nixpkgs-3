From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: Stop crashing when trying to open dialog boxes
Date: Mon, 20 May 2019 12:05:49 +0000
Message-ID: <61738.c493958584@nixpkgs.nixlore.dev>
In-Reply-To: <61738@nixpkgs.nixlore.dev>
References: <61738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61738#issuecomment-493958584
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you, I've switched the package to `wrapGAppsHook`. I had to put `gobject-introspection` into `buildInputs` to make it launch, is that the correct place for it?

:sparkles: Great.

And no this is actually part of the ongoing issue in https://github.com/NixOS/nixpkgs/issues/56943. We just need to disable `strictDeps` for now like (https://github.com/lzhang10/nixpkgs/commit/a995db655b52eea7aafa7b0ebfbe124e69e4e1ae)

##### be sure to link to the issue for easy cleanup when it actually gets fixed
