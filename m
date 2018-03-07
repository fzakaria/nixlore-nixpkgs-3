From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Wed, 07 Mar 2018 00:26:56 +0000
Message-ID: <28029.rc172706276@nixpkgs.nixlore.dev>
In-Reply-To: <28029.patch.806edaa0a20d@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.patch.806edaa0a20d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r172706276
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
> @@ -147,6 +147,10 @@ export ${role_pre}CXX=@named_cxx@
>  export CC${role_post}=@named_cc@
>  export CXX${role_post}=@named_cxx@
>  
> +# If unset, assume the default hardening flags.
> +: ${NIX_HARDENING_ENABLE="fortify stackprotector pic strictoverflow format relro bindnow"}

When I split up into two variables, this will contain just the flags that make sense for the cc wrapper. Similarly for the bintools' setup-hook.
