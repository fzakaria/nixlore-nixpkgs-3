From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.phpfpm.pools.<name>.phpEnv` values are not quoted
Date: Sat, 08 Feb 2020 13:00:09 +0000
Message-ID: <79469.c583734531@nixpkgs.nixlore.dev>
In-Reply-To: <79469@nixpkgs.nixlore.dev>
References: <79469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79469#issuecomment-583734531
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that you’re right and that it wouldn’t be feasible to quote all strings, my reading of the format suggests that numbers, PHP constants, INI constants, expressions and references should be unquoted. It’s unclear which of these are valid to provide to `env[...] =` directives (numbers certainly could be handled like I suggest booleans are) so it probably isn’t feasible to quote every string - updating the documentation is probably the best we can do.
