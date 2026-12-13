From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuarocksPackage: pass every makeWrapperArgs element to wrapProgram
Date: Sun, 13 Dec 2026 10:09:09 +0000
Message-ID: <601705.rc4903483134@nixpkgs.nixlore.dev>
In-Reply-To: <601705.patch.b39b791028d4@nixpkgs.nixlore.dev>
References: <601705@nixpkgs.nixlore.dev> <601705.patch.b39b791028d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601705#discussion_r4903483134
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213100909.RdnE6CQ_3PgLlUQhCCFzNsMuLAc7OBqhmvEwFudDqf8@z>

> diff --git a/pkgs/development/interpreters/lua-5/wrap.sh b/pkgs/development/interpreters/lua-5/wrap.sh
> @@ -53,8 +53,13 @@ wrapLuaProgramsIn() {
>  
>      # Add any additional arguments provided by makeWrapperArgs
>      # argument to buildLuaPackage.
> -    # makeWrapperArgs
> -    local -a user_args="($makeWrapperArgs)"
> +    # We need to support both the case when makeWrapperArgs

quibble/suggestion: delete this comment and add a shorter `# array` and `# IFS-separated string` comment to each branch.
