From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Read only nix store coupled with NPM global installations
Date: Mon, 28 Jul 2014 12:00:23 +0000
Message-ID: <3393.c50329547@nixpkgs.nixlore.dev>
In-Reply-To: <3393@nixpkgs.nixlore.dev>
References: <3393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3393#issuecomment-50329547
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's intended. This is in fact pretty much the essence of the purely functional model: packages don't change after they have been built, so a command like `npm -install -g` can't be allowed to modify packages in the store.
