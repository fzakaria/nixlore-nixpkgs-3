From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change the order of locale archive search path
Date: Wed, 29 Apr 2020 22:54:04 +0000
Message-ID: <85823.c621510286@nixpkgs.nixlore.dev>
In-Reply-To: <85823@nixpkgs.nixlore.dev>
References: <85823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85823#issuecomment-621510286
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, that _might be_ a reason to leave 3 (but still move it to the last place on the list).

However, I think, it should be made illegal to do anything nix-related with `LOCALE_ARCHIVE` unset. So either the default shellHook should set `LOCALE_ARCHIVE` to the one from item 4, or `nix-shell` itself should to it (it gets linked to glibc, so it can find this location, right?).
