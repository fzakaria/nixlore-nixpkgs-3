From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Consolidate platform configurations (used for crossSystem)
Date: Wed, 24 May 2017 21:43:46 +0000
Message-ID: <26037.rc118373053@nixpkgs.nixlore.dev>
In-Reply-To: <26037.patch.c66ff8ec3ce3@nixpkgs.nixlore.dev>
References: <26037@nixpkgs.nixlore.dev> <26037.patch.c66ff8ec3ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26037#discussion_r118373053
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -0,0 +1,130 @@
> +# These can be passed to nixpkgs as either the `localSystem` or

The same of this file is a bit odd, given that to actually use most of the platforms in `platforms.nix` you need to indirectly cross compile the bootstrap tools using this file, making them not examples anymore. Maybe `predefined-crosses` or something.

Though I guess in the longer run these should be merged into `platforms.nix` anyway...
