From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ltk: fix haskell-gi-overloading dependency
Date: Mon, 23 Oct 2017 11:38:40 +0000
Message-ID: <30462.rc146238255@nixpkgs.nixlore.dev>
In-Reply-To: <30462.rc145242525@nixpkgs.nixlore.dev>
References: <30462@nixpkgs.nixlore.dev> <30462.rc145242525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30462#discussion_r146238255
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -978,4 +978,7 @@ self: super: {
>    # https://github.com/mgajda/json-autotype/issues/15
>    json-autotype = doJailbreak super.json-autotype;
>  
> +  # foo

It seems `leksah`s tests where disabled, as they are currently broken: https://github.com/leksah/leksah/commit/2fb3da75e32a79815dcfb2d5da16ac6d15caa351

I will update the PR to disable tests, too.
