From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postfix: add whitespace support for submission parameters
Date: Tue, 22 Dec 2026 10:26:00 +0000
Message-ID: <605285.r6457836333@nixpkgs.nixlore.dev>
In-Reply-To: <605285@nixpkgs.nixlore.dev>
References: <605285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605285#pullrequestreview-6457836333
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222102600.5oKPQVPmsO6CLp3wvmdzbi9EFQ3mE2uXSAgDYA2VKyY@z>

Approved.

Tested the generated syntax against `postconf -P`/`-M` from our postfix 3.11.8. The long form works as advertised: `-o { smtpd_client_restrictions = permit_sasl_authenticated, reject }` parses correctly, and so do values with their own balanced braces, like `{ smtpd_milters = {inet:a:1, connect_timeout=10s} }`. Values without whitespace render exactly as before, so existing configs don't change.

A few remarks:

1. **Newlines aren't actually protected.** `\n` and `\r` are in the trigger list, but braces don't help with them: master.cf is read line by line. With a newline inside the braces, postfix fails with `missing '}'` and then `fatal: … bad field count`. A multi-line Nix string (e.g. `''…''`) would still produce a broken master.cf. I'd either replace newlines with spaces, or reject them with an assertion or a restricted option type. That applies whether or not we adopt @dotlambda's suggestion.

2. **+1 on always using the long form.** I checked that `-o { name = value }` parses the same as `-o name=value` for ordinary values. Always using it removes the whitespace detection entirely and makes the helper a one-liner. The only cost is a slightly noisier master.cf.

3. **Nit:** a value containing an unbalanced `}` ends the group early (`syntax error after '}'`). It's rare enough that a sentence in the option descriptions would do.

4. **Test:** `nixos/tests/postfix.nix` already sets `submissionsOptions`. Adding a value with a space, e.g. `smtpd_client_restrictions = "permit_sasl_authenticated, reject";`, plus a `postconf -P` assertion would cover this cheaply.

Otherwise LGTM. Factoring out the duplicated `mkKeyVal` is a nice cleanup.

Reviewed-by: peti <peti@users.noreply.github.com>
