From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Wed, 07 Mar 2018 00:44:37 +0000
Message-ID: <28029.rc172709150@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc172706276@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc172706276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r172709150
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

(For posterity: per IRC convo, I not sure if we're going with the split variables over the unified variable approach. In light of this, the above comment might be misleading.)
