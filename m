From: "amurrayc" <amurrayc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: fix enableNumpy option
Date: Wed, 11 Mar 2020 17:12:54 +0000
Message-ID: <81313.c597757414@nixpkgs.nixlore.dev>
In-Reply-To: <81313@nixpkgs.nixlore.dev>
References: <81313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81313#issuecomment-597757414
X-GitHub-Login: amurrayc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't quite work for me.

It looks like addons are loaded before this command executes.  At least this is true for the Archipack Pro addon.

I get:

> Archipack PRO 2.2.6 : error while loading preset
> No module named 'numpy'

Importing numpy from the blender python console works fine.

If I then go into Preferences and toggle the addon it loads correctly (although settings are lost so it's not a very satisfactory workaround).

This was working before (for < 2.82)
