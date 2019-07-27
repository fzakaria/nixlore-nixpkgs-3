From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris-free: GOG integration broken due to missing dependency
Date: Sat, 27 Jul 2019 13:44:41 +0000
Message-ID: <65416.c515685293@nixpkgs.nixlore.dev>
In-Reply-To: <65416@nixpkgs.nixlore.dev>
References: <65416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65416#issuecomment-515685293
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you can fix this by adding `glib-networking` to `buildInputs`. `wrapGAppsHook` will take care of the additional wrapping needed for it.
