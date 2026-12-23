From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/fail2ban: various fixes
Date: Wed, 23 Dec 2026 12:11:24 +0000
Message-ID: <605958.rc5032285348@nixpkgs.nixlore.dev>
In-Reply-To: <605958.rc5025015149@nixpkgs.nixlore.dev>
References: <605958@nixpkgs.nixlore.dev> <605958.rc5025015149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605958#discussion_r5032285348
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fail2ban.nix b/nixos/tests/fail2ban.nix
> @@ -70,5 +84,23 @@
> [...]
> +    # Verify that jails referencing a filter by string name load properly
> +    machine.succeed("fail2ban-client status custom-dropbear")
> +    regexes = machine.succeed("fail2ban-client get custom-dropbear failregex")
> +    t.assertIn("[0]:", regexes)
> +
> +    # Verify that filters with list values get serialized correctly
> +    regexes = machine.succeed("fail2ban-client get custom-list failregex")
> +    t.assertIn("|- [0]: ^.*custom auth failure 1 from <HOST>$", regexes)

Oops, sorry. I _did_ run the tests before merging, so I don't know what happened here...
