From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildEnv: enable strictDeps
Date: Thu, 03 Dec 2026 00:11:29 +0000
Message-ID: <555734.rc4777995731@nixpkgs.nixlore.dev>
In-Reply-To: <555734.patch.4fa4c072dde4@nixpkgs.nixlore.dev>
References: <555734@nixpkgs.nixlore.dev> <555734.patch.4fa4c072dde4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555734#discussion_r4777995731
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203001129.XW21hr2-4oIYVEQv3LOwUaTRcvtvKgGNeqSZh1A1BNc@z>

> diff --git a/pkgs/test/buildenv.nix b/pkgs/test/buildenv.nix
> @@ -337,18 +337,41 @@ let
>      };
>    };
>  
> +  tests-strictDeps = {
> +    testStrictDepsExplicitlyFalse = {

I have a hard time making sense of this name. I see the structuredAttrs version above, same reasoning applies there.
You're testing that `strictDeps` is implicitly true, no? I guess the `Explicitly` can be argued for, but where does `False` come from?
