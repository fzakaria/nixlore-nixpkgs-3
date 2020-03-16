From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Mon, 16 Mar 2020 19:47:25 +0000
Message-ID: <75584.c599728019@nixpkgs.nixlore.dev>
In-Reply-To: <75584@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#issuecomment-599728019
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Yeah it will change a bit, specifically all the bits regarding `lazyAttrsOf` and `unset` won't be needed anymore, because with https://github.com/NixOS/nixpkgs/pull/82743, such an unstructured option recursively depending on itself shouldn't be a problem anymore (because you'd explicitly declare the option you depend on). This also has nicer semantics.
