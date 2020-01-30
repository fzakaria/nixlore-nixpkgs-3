From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.gnome3: port to python
Date: Thu, 30 Jan 2020 14:56:04 +0000
Message-ID: <76157.rc372996724@nixpkgs.nixlore.dev>
In-Reply-To: <76157.rc372990874@nixpkgs.nixlore.dev>
References: <76157@nixpkgs.nixlore.dev> <76157.rc372990874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76157#discussion_r372996724
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gnome3.nix b/nixos/tests/gnome3.nix
> @@ -24,41 +24,53 @@ import ./make-test.nix ({ pkgs, ...} : {
> [...]
> -      $machine->screenshot("screen");
> +      with subtest("Open Gnome Terminal"):
> +          machine.succeed(
> +              "${gnomeTerminalCommand}"
> +          )
> +          # correct output should be (true, '"Gnome-terminal"')
> +          machine.wait_until_succeeds(
> +              "${wmClass} | grep -q 'gnome-terminal-server'"

yep, that's a copy and paste error for the comment. Under wayland it's a different wmclass
