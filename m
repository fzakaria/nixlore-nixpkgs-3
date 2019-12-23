From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move renames to their appropriate places
Date: Mon, 23 Dec 2019 15:39:37 +0000
Message-ID: <61570.c568506973@nixpkgs.nixlore.dev>
In-Reply-To: <61570@nixpkgs.nixlore.dev>
References: <61570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61570#issuecomment-568506973
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - It breaks `disabledModules`, because disabling a module that has a
renamed option wouldn't disable the rename, but of course if the module
is disabled, the rename doesn't actually work because the option it
renames to doesn't exist anymore.

Turns out this is wrong, even with this change it doesn't work. A `disabledModules` currently only disables that very module, not also all the imports it does. However I'm looking into changing the module system to do that.
