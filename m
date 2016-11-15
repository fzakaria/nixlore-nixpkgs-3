From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3 module: refactor
Date: Tue, 15 Nov 2016 08:24:15 +0000
Message-ID: <20385.c260577382@nixpkgs.nixlore.dev>
In-Reply-To: <20385@nixpkgs.nixlore.dev>
References: <20385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20385#issuecomment-260577382
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The original intention for having a dedicated i3-gaps window manager was for people who know the fork by its name to be able to use it in NixOS without any additional documentation required.

As a personal preference, I think having extra documentation and using a `package` option that is consistent with other modules, is better than having a 2 modules in a single file with non-standard module code.

Non-standard module code is bad for maintainance, and two modules in a single file force the modules to share the same `meta` information and can lead to maintainership issues, so it should be avoided.

I understand the point of view of making things user friendly, but as `i3-gaps` is more a fork than a different window manager, it feels more natural to have it as option to the `i3` module than as an entirely new window manager module.
If we start to add modules for every variation of window managers like `i3-gaps` or `bspwm-unstable`, things will quickly become hard to manage.

Adding some documentation, or an option such as `windowManager.i3.enable-gaps` to use the `i3-gaps` package feel like a good compromise between user-friendliness and modularity.

> Is there any possibility to have your refactoring without changing the user interface?

It is possible to make alias options, or option redirections but I am not sure it is worth as a close term goal is to make window managers use extensible option types, so the main interface will change anyways.

Note: This was not clearly stated in the description, but this PR is a cleanup in preparation to use extensible option types for window managers. (replacing every `windowManager.foo.enable` in favor of a single `enum` option shared between all the window manager modules)
