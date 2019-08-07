From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix store on nilfs2 does not work out of the box
Date: Wed, 07 Aug 2019 11:33:00 +0000
Message-ID: <65548.c519057810@nixpkgs.nixlore.dev>
In-Reply-To: <65548@nixpkgs.nixlore.dev>
References: <65548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65548#issuecomment-519057810
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The read-only `/nix/store` mount is generally just a bind mount piggy-backing on the read-write `/` or `/nix` mount, and shouldn't break it I think (and for writing to the store, nix remounts it read-write in a separate mount namespace).
