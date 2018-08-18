From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix documentation of default option priority
Date: Sat, 18 Aug 2018 17:39:33 +0000
Message-ID: <45130.c414074516@nixpkgs.nixlore.dev>
In-Reply-To: <45130@nixpkgs.nixlore.dev>
References: <45130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45130#issuecomment-414074516
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `1000` value is [`mkDefault`](https://github.com/NixOS/nixpkgs/blob/e2915cec9c913ef9b416000cfa22bc83e5ede374/lib/modules.nix#L497)'s, which is what will end up being used by **option definitions**; it is "*used in config sections of non-user modules to set a default*".

Though, this is a bit misleading as the [*default value* of an option](https://github.com/NixOS/nixpkgs/blob/e2915cec9c913ef9b416000cfa22bc83e5ede374/lib/modules.nix#L288-L291) has [priority `1500`, as set by `mkOptionDefault`](https://github.com/NixOS/nixpkgs/blob/e2915cec9c913ef9b416000cfa22bc83e5ede374/lib/modules.nix#L496)

AFAICT, 100 is the default priority of *a user configuration*; e.g. a configuration in `configuration.nix`.
