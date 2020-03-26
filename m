From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Thu, 26 Mar 2020 02:06:44 +0000
Message-ID: <75584.c604185898@nixpkgs.nixlore.dev>
In-Reply-To: <75584@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#issuecomment-604185898
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still not done, but update:
- The whole `unset` and `lazyAttrsOf` business is just damn ugly and brittle, I couldn't bring myself to leave this in. With https://github.com/NixOS/nixpkgs/pull/82743, this really won't be necessary anymore for recursive assignments.
- Formats now support passing of parameters, the `listsAsDuplicateKeys` thing is implemented for INI

Still need to finish the docs though
