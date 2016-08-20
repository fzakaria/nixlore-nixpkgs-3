From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Infinality: update fontconfig-ultimate, add cairo patches
Date: Sat, 20 Aug 2016 11:08:19 +0000
Message-ID: <17846.c241193589@nixpkgs.nixlore.dev>
In-Reply-To: <17846@nixpkgs.nixlore.dev>
References: <17846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17846#issuecomment-241193589
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, that cannot be done on NixOS easily because of one of primary properties of Nix: dependencies are strictly specified in all packages, and any change in a dependency causes rebuild of everything downstream. For this suggestion it means that if the user changes those options, it would trigger source rebuild of all GUI-related things (since they all use freetype in the end).

That means that we need to rely on runtime switches instead to control such behaviour, which exist both for subpixel rendering (in XML config files I think) and Infinality (via environment variables).
