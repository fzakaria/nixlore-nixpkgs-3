From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: tests: firefox: make more comprehensive
Date: Thu, 16 Mar 2017 17:19:45 +0000
Message-ID: <23924.rc106478851@nixpkgs.nixlore.dev>
In-Reply-To: <23924.patch.14a341204847@nixpkgs.nixlore.dev>
References: <23924@nixpkgs.nixlore.dev> <23924.patch.14a341204847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23924#discussion_r106478851
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
> @@ -8,15 +8,21 @@ import ./make-test.nix ({ pkgs, ... }: {
> [...]
>      ''
>        $machine->waitForX;
> -      $machine->execute("firefox file://${pkgs.valgrind.doc}/share/doc/valgrind/html/index.html &");
> +      $machine->execute("xterm -e 'firefox file://${pkgs.valgrind.doc}/share/doc/valgrind/html/index.html' &");
>        $machine->waitForWindow(qr/Valgrind/);
>        $machine->sleep(40); # wait until Firefox has finished loading the page
> +      $machine->execute("xdotool key space"); # do I want to make Firefox the
> +                             # default browser? I just want to close the dialog

Just an off-topic question, how do you debug the test driver? I tried to unbrick gdm test, but I have no idea in what state the desktop is.
