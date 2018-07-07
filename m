From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord autostart issue
Date: Sat, 07 Jul 2018 13:10:19 +0000
Message-ID: <43109.c403214678@nixpkgs.nixlore.dev>
In-Reply-To: <43109@nixpkgs.nixlore.dev>
References: <43109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43109#issuecomment-403214678
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's probably because it's trying to run `.Discord-wrapped` instead of `Discord`. There's nothing we can do about that; the wrapper is needed to setup the path correctly, see https://github.com/NixOS/nixpkgs/blob/bab973a28b3d8e565300e798cc43e63fb2bf2a0c/pkgs/applications/networking/instant-messengers/discord/default.nix#L37
You might want to ask upstream to fix this: https://support.discordapp.com/hc/en-us/articles/115000465492
