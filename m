From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: provide selected session to custom session
Date: Thu, 16 Dec 2021 04:31:45 +0000
Message-ID: <67260.rc770217048@nixpkgs.nixlore.dev>
In-Reply-To: <67260.patch.a23798e4788c@nixpkgs.nixlore.dev>
References: <67260@nixpkgs.nixlore.dev> <67260.patch.a23798e4788c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67260#discussion_r770217048
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -109,7 +109,7 @@ let
>  
>        # Allow the user to setup a custom session type.
>        if test -x ~/.xsession; then
> -          exec ~/.xsession
> +          eval exec ~/.xsession "$@"

Why `eval`?
