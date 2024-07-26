From: "dscheuneman" <dscheuneman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd user-units can't be easily enabled/disabled per user
Date: Fri, 26 Jul 2024 21:00:44 +0000
Message-ID: <21460.c2253499996@nixpkgs.nixlore.dev>
In-Reply-To: <21460@nixpkgs.nixlore.dev>
References: <21460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21460#issuecomment-2253499996
X-GitHub-Login: dscheuneman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI for anyone who needs a workaround:
> 
> ```nix
> {
>   systemd.user.services.${name}.unitConfig.ConditionUser = "!@system"; # or ["user1" "!user2"]
> }
> ```

or `ConditionGroup`
