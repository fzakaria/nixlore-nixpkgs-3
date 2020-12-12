From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Sat, 12 Dec 2020 13:22:28 +0000
Message-ID: <73223.c743755600@nixpkgs.nixlore.dev>
In-Reply-To: <73223@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#issuecomment-743755600
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin since you asked on `IRC` again about letting `php-fpm` run as a non `root` user without `systemd` `socket` units I thought I should better clarify why that isn't an option that I see working out:
- Scenario 1: utilize something like `RuntimeDirectory` to provision a directory with appropriate permissions for `php-fpm` to create a socket in.
  - `php-fpm` fails with `[ERROR] [pool pool1] failed to chown() the socket '/run/php-fpm-pool1/pool1.sock': Operation not permitted (1)` when `settings."listen.owner"` differs from `user` because `php-fpm` can't create a socket as a different user.
- Scenario 2: start granting `AmbientCapabilities` like `CAP_CHOWN` to the `systemd` `service` unit
  - I would ask you consider, but not run, the following script with this scenario: ```<?php chown('/etc/nixos`); unlink(`/etc/nixos/configuration.nix`);``` and note how capabilities are passed down from the `php-fpm` master process to all children processes.

If there is a scenario I have overlooked in which we can run `php-fpm` as a non `root` user **without** utilizing `systemd` `socket` units please let me know.

ping @flokli as a reminder of our tentative meeting to discuss `switch-to-configuration.pl` over the winter break :wink:
