From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-generic: add meta attribute checking
Date: Mon, 01 May 2017 16:53:37 +0000
Message-ID: <25304.c298372774@nixpkgs.nixlore.dev>
In-Reply-To: <25304@nixpkgs.nixlore.dev>
References: <25304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25304#issuecomment-298372774
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would set an environment variable; and `nix-shell` is closer to `nix-build`; I actually would make `nix-env -i` invocations of the `nix-build` kind and only `-qa` lax.

There would be some slight difference in behaviour, true, but at least in case of success the hashes would be the same, so not that bad… I doubt we can go more confusing that the current `broken`/`override` interaction.
