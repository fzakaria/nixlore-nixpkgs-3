From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS tests: Wait for shell for 10x longer (50m)
Date: Tue, 30 Oct 2018 08:19:25 +0000
Message-ID: <49441.rc229209801@nixpkgs.nixlore.dev>
In-Reply-To: <49441.patch.9bc10e129169@nixpkgs.nixlore.dev>
References: <49441@nixpkgs.nixlore.dev> <49441.patch.9bc10e129169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49441#discussion_r229209801
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/Machine.pm b/nixos/lib/test-driver/Machine.pm
> @@ -250,7 +250,8 @@ sub connect {
>          $self->start;
>  
>          local $SIG{ALRM} = sub { die "timed out waiting for the VM to connect\n"; };
> -        alarm 300;
> +        # 50 minutes
> +        alarm 3000;

Maybe add to your comment that it should probably be reverted, and is added due to #49384
