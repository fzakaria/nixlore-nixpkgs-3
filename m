From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS module for GNU Mailman Core
Date: Fri, 30 Aug 2019 13:36:30 +0000
Message-ID: <67708.rc319515192@nixpkgs.nixlore.dev>
In-Reply-To: <67708.patch.c1c1ce72213d@nixpkgs.nixlore.dev>
References: <67708@nixpkgs.nixlore.dev> <67708.patch.c1c1ce72213d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67708#discussion_r319515192
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -0,0 +1,120 @@
> [...]
> +        message = "Postfix's recipientDelimiter must be set to '+'.";
> +      }
> +    ];
> +
> +    users.users = singleton {
> +      name = "mailman";
> +      group = "mailman";
> +      uid = config.ids.uids.mailman;

Not sure why you pushed these id reserves [to master](https://github.com/NixOS/nixpkgs/commit/95c021393f3)? PR's are there to get a second pair of eyes to look at changes, I gave you a review in [the previous PR](https://github.com/NixOS/nixpkgs/pull/67461#discussion_r318253808), but arguing that a change is fine because you already pushed it to master isn't alright.
