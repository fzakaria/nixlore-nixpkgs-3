From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/timezone: port to python
Date: Tue, 03 Dec 2019 15:46:45 +0000
Message-ID: <74858.rc353257922@nixpkgs.nixlore.dev>
In-Reply-To: <74858.patch.07be58088927@nixpkgs.nixlore.dev>
References: <74858@nixpkgs.nixlore.dev> <74858.patch.07be58088927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74858#discussion_r353257922
X-GitHub-Login: tfc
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

can you make comments like "Adjustment should persist across a reboot" a subtest, so this information is even visible in the log?
