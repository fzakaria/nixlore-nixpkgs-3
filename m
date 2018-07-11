From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-option: don't abort in case of evaluation errors
Date: Wed, 11 Jul 2018 08:18:54 +0000
Message-ID: <43147.rc201601713@nixpkgs.nixlore.dev>
In-Reply-To: <43147.rc201527729@nixpkgs.nixlore.dev>
References: <43147@nixpkgs.nixlore.dev> <43147.rc201527729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43147#discussion_r201601713
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option.sh b/nixos/modules/installer/tools/nixos-option.sh
> @@ -87,7 +92,6 @@ EOF
>  ' <<EOF
>  $result
>  EOF
> -      return 1;

<del> good catch, that shouldn't be part of the patch :) </del>

This ensures that after `evalNix` the script doesn't abort. If e.g. the evaluation of the current value of an option fails the script shouldn't stop, but should print additional properties of the option instead.
