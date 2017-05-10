From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing compiler paths
Date: Wed, 10 May 2017 09:11:00 +0000
Message-ID: <25637.c300422979@nixpkgs.nixlore.dev>
In-Reply-To: <25637@nixpkgs.nixlore.dev>
References: <25637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25637#issuecomment-300422979
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Libraries aren't discovered from the user profile. You should use nix-shell instead — in the ideal case, you won't need to use virtualenv or pip at all. You can get a shell with python and the bcrypt library using `nix-shell -p 'python[3].withPackages (ps: [ps.bcrypt])'`. Because this is such a common question, I'm writing an entry for it (a bit more detailed than this) [over here](https://github.com/nixos-users/wiki/wiki/FAQ), should be done soon!
