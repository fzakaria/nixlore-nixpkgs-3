From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.phpfpm.pools.<name>.phpEnv` values are not quoted
Date: Tue, 18 Feb 2020 16:34:37 +0000
Message-ID: <79469.c587552082@nixpkgs.nixlore.dev>
In-Reply-To: <79469@nixpkgs.nixlore.dev>
References: <79469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79469#issuecomment-587552082
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be more intuitive if the option took `attrsOf (oneOf [ str int bool ])` and any `str` type values were quoted in the configuration file - I think that this would avoid cases where the generated configuration file is invalid and the service fails to start as a result.

Users would still be able to use `services.phpfpm.pools.<name>.extraConfig` for the cases where they want an unquoted value, such as a PHP constant, INI constant, expression or reference - ultimately however, if this case isn't as rare (for `phpEnv` specifically) as I suspect, then the current behaviour might be better.

Either way, adding support for config validation using `phpfpm --test` would be useful. Unfortunately, I don't have time to prepare a PR for this at the moment.
