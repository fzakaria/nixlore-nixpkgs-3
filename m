From: "djahandarie" <djahandarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a derefPath function that copies a path to the store
Date: Wed, 12 Dec 2018 16:34:37 +0000
Message-ID: <37730.c446653116@nixpkgs.nixlore.dev>
In-Reply-To: <37730@nixpkgs.nixlore.dev>
References: <37730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37730#issuecomment-446653116
X-GitHub-Login: djahandarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though, I think this might not work correctly with sandboxing, because it creates a derivation which the sandboxed builder runs and tries to `cp` from the src path, which may not be in the nix store.
