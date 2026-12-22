From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/fail2ban: various fixes
Date: Tue, 22 Dec 2026 22:49:10 +0000
Message-ID: <605958.rc5025015149@nixpkgs.nixlore.dev>
In-Reply-To: <605958.patch.a513c39b544a@nixpkgs.nixlore.dev>
References: <605958@nixpkgs.nixlore.dev> <605958.patch.a513c39b544a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605958#discussion_r5025015149
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222224910.V00uPLQSM6l5EPiWuIo-CBSc4T27BG1QAyGk8K-Bsfo@z>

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

I think the reason for the test failures is the `<HOST>` part, which gets expanded by fail2ban.

Since I have an open pull request, which (among other things) reorganizes the tests, I managed to fix the problem while rebasing onto the current master.
If anybody wants to check it out: #565770.
