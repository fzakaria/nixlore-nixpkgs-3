From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{modules,tests}/teeworlds: init
Date: Fri, 12 Jun 2020 18:51:38 +0000
Message-ID: <87178.rc439589803@nixpkgs.nixlore.dev>
In-Reply-To: <87178.patch.6d1ca7db4abb@nixpkgs.nixlore.dev>
References: <87178@nixpkgs.nixlore.dev> <87178.patch.6d1ca7db4abb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87178#discussion_r439589803
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/teeworlds.nix b/nixos/tests/teeworlds.nix
> @@ -0,0 +1,55 @@
> [...]
> +      client2.execute("teeworlds 'player_name Bob;connect server'&")
> +      server.wait_until_succeeds(
> +          'journalctl -u teeworlds -e | grep --extended-regexp -q "team_join player=\'[0-9]:Bob"'
> +      )
> +
> +      server.sleep(10)  # wait for a while to get a nice screenshot
> +
> +      client1.screenshot("screen_client1")

I like this part.
