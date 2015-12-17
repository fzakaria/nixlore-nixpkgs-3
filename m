From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-serve user added to nix-daemon allowed users
Date: Thu, 17 Dec 2015 19:39:53 +0000
Message-ID: <11784.c165559340@nixpkgs.nixlore.dev>
In-Reply-To: <11784@nixpkgs.nixlore.dev>
References: <11784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11784#issuecomment-165559340
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I added an additional value constructor called mkIfUserDefined, which will only assign the value if the user defined it. This allows you to have generous defaults such as those being used in `nix.allowedUsers`, while still making it possible for modules to extend the user supplied definitions where this makes sense.
