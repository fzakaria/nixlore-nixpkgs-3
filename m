From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/networkd: update configuration options
Date: Sun, 08 Mar 2020 08:49:00 +0000
Message-ID: <82026.c596181097@nixpkgs.nixlore.dev>
In-Reply-To: <82026@nixpkgs.nixlore.dev>
References: <82026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82026#issuecomment-596181097
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, it was on my todo list! (shame on me: I still use `extraConfig` for that part ><)

One thing though: the systemd configuration parser won't error when encountering some unknown keys. That's kind of an issue when we'll update systemd and a key has been removed/renamed. The module could silently break.

One way to mitigate that problem is to add some nixos tests and check that each networkd directive has indeed been applied to a test network. We started doing that in nixos/tests/systemd-networkd.nix.

Do you plan to add some tests for the RA/DHCPv6 setup? If you don't, could you please wait for me to add some RA-related tests before merging that?
