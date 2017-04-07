From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove duplicate `wrapperDir` PATH addition
Date: Fri, 07 Apr 2017 13:11:08 +0000
Message-ID: <24703.rc110385487@nixpkgs.nixlore.dev>
In-Reply-To: <24703.rc110366291@nixpkgs.nixlore.dev>
References: <24703@nixpkgs.nixlore.dev> <24703.rc110366291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24703#discussion_r110385487
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -168,9 +168,6 @@ in
>  
>           ${cfg.extraInit}
>  
> -         # The setuid/setcap wrappers override other bin directories.
> -         export PATH="${config.security.wrapperDir}:$PATH"
> -
>           # ~/bin if it exists overrides other bin directories.
>           export PATH="$HOME/bin:$PATH"

@0xABAB, That's unrelated to this patch. But if in a separate commit, I don't care. (Although my personal preference is to quote too much than too little.)
