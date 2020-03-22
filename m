From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Sun, 22 Mar 2020 19:16:41 +0000
Message-ID: <75584.c602257959@nixpkgs.nixlore.dev>
In-Reply-To: <75584@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#issuecomment-602257959
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I think this is needed in its current state after all. While with https://github.com/NixOS/nixpkgs/pull/82743 it's possible to get around infinite recursion by declaring an option, you might not always want to do that. With the `lazyAttrsOf` and `unset` bits here you can avoid infinite recursion even without declaring options for everything that depends on other things.
