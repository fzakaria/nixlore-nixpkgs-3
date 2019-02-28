From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/amazon-init: add ec2.userData option to copy config only once (closes #41826)
Date: Thu, 28 Feb 2019 14:19:05 +0000
Message-ID: <52945.rc261213931@nixpkgs.nixlore.dev>
In-Reply-To: <52945.patch.0cb721dfa2c6@nixpkgs.nixlore.dev>
References: <52945@nixpkgs.nixlore.dev> <52945.patch.0cb721dfa2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52945#discussion_r261213931
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
> @@ -12,33 +12,44 @@ let
> [...]
>        else
> -        echo "user data does not appear to be a Nix expression; ignoring"
> +        echo "no user data is available"
>          exit
>        fi
>      else
> -      echo "no user data is available"
> +      echo "/etc/nixos/.initialized exists; ignoring"

```suggestion
      echo "$nonce exists; ignoring"
```
