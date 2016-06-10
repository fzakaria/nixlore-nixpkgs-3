From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3-gaps: init at 4.12
Date: Fri, 10 Jun 2016 00:18:34 +0000
Message-ID: <15917.c225063612@nixpkgs.nixlore.dev>
In-Reply-To: <15917@nixpkgs.nixlore.dev>
References: <15917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15917#issuecomment-225063612
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm -1 on this PR

i'd prefer if all i3 related package, extensions, patches, forks are in `pkgs/applications/window-managers/i3` folder. 

also there is really no need to have another nixos module. you can introduce `package` where by default is `i3` and anybody can override it. this is quite standard across other modules. i'd say it is more important to keep consistency across nixpkgs rather then please each maintainer.

also it should be possible to have `windowManager.default = 'i3-gaps'` while reusing the same module. you would just need to set name of session name from above configured package name.
