From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildGoPackage: move `goDeps` from `JSON` to `nix`
Date: Wed, 10 Aug 2016 12:53:04 +0000
Message-ID: <17254.c238857128@nixpkgs.nixlore.dev>
In-Reply-To: <17254@nixpkgs.nixlore.dev>
References: <17254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17254#issuecomment-238857128
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm sorry for the late reply. I think we should try to avoid changing the deps format too much. Having the tooling produce the wrong format is going to be confusing otherwise.

I think we all agree that the `libs.json` is not necessary, so that could go into it's own PR.

Regarding the deps format, I think it would be best to keep in NIXON format (aka: only the data bits). How hard would it be to output the exact same JSON data structure but in Nix instead? (and maybe add a version format key so we can evolve the schema)
