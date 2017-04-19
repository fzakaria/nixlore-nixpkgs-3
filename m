From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Output indices
Date: Wed, 19 Apr 2017 15:57:52 +0000
Message-ID: <18760.c295321756@nixpkgs.nixlore.dev>
In-Reply-To: <18760@nixpkgs.nixlore.dev>
References: <18760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18760#issuecomment-295321756
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin `command-not-found` is broken due to https://github.com/NixOS/nixos-channel-scripts/issues/13, it used to work before that change I believe. 

Hydra currently generates a `{.ls,.ls.xz}` file for each `nar` that it pushes to the cache, so you can simply fetch all those files to generate the db. This is also how `generate-programs-index.cc` is implemented. I don't see how this solution would be better. (You can fetch all of the listings in about 5 mins max to build the index)
