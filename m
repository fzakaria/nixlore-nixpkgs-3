From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opendkim: Deprecate configFile in favor of settings option
Date: Thu, 26 Mar 2020 19:58:35 +0000
Message-ID: <82379.c604653332@nixpkgs.nixlore.dev>
In-Reply-To: <82379@nixpkgs.nixlore.dev>
References: <82379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82379#issuecomment-604653332
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now tested this successfully, would like to merge soon.

@aanderse What do you think about having `configFile` options in addition to `settings` options? Because if both of them exist, there's the problems:
- Assigning to `settings` doesn't guarantee that it ends up in the `configFile` (if the user overrides the generated one)
- Modules can't read settings reliably at evaluation time, because if `configFile` is specified, all the `settings` ones won't apply.

Previously I argued that it makes sense to allow `configFile` because sometimes you just want to set this directly, or to an impure path. But now I'm thinking this would better be done by overriding `ExecStart` or so directly (with a `mkForce`, indicating that something (above things) break).
