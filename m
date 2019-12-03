From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/timezone: port to python
Date: Tue, 03 Dec 2019 16:28:47 +0000
Message-ID: <74858.rc353284457@nixpkgs.nixlore.dev>
In-Reply-To: <74858.rc353257922@nixpkgs.nixlore.dev>
References: <74858@nixpkgs.nixlore.dev> <74858.rc353257922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74858#discussion_r353284457
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/timezone.nix b/nixos/tests/timezone.nix
> @@ -1,45 +1,45 @@
> [...]
>  
>        # Adjustment should persist across a reboot
> -      $machine->shutdown;
> -      $machine->waitForUnit("dbus.socket");
> -      my @dateResult = $machine->execute('date -d @0 "+%Y-%m-%d %H:%M:%S"');
> -      print $dateResult[1];
> -      $dateResult[1] eq "1970-01-01 09:00:00\n" or die "Timezone adjustment was not persisted";
> +      machine.shutdown()

@tfc done
