From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request for fail-safe rollback feature
Date: Mon, 13 Feb 2023 16:17:40 +0000
Message-ID: <65477.c1428227052@nixpkgs.nixlore.dev>
In-Reply-To: <65477@nixpkgs.nixlore.dev>
References: <65477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65477#issuecomment-1428227052
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to see if I can tackle this in the coming weeks. I'm thinking a commit should consist of something like `cp /nix/var/nix/profiles/system /nix/var/nix/profiles/system-fallback` and a rollback should do the reverse, followed by `/nix/var/nix/profiles/system/bin/switch-to-configuration`. I'll probably make the choice of `switch` or `boot` a configuration choice as well.
