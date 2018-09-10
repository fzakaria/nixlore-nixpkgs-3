From: "brendan-hall" <brendan-hall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Factorio downloads fail to login
Date: Mon, 10 Sep 2018 11:52:49 +0000
Message-ID: <46267.c419886282@nixpkgs.nixlore.dev>
In-Reply-To: <46267@nixpkgs.nixlore.dev>
References: <46267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46267#issuecomment-419886282
X-GitHub-Login: brendan-hall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to collate information here, we now have the ability to download packages using a token based download link. Essentially, we just have to pass the username and token as URL-params now.

https://factorio.com/get-download/{version}/{build}/{distro}?username={username}&token={token}

Tokens can be obtained from the preexisting link:
https://auth.factorio.com/api-login?username={username}&password={password}&require_game_ownership={optional_bool}

More info on that on the [official wiki](https://wiki.factorio.com/Web_authentication_API) or on the [unofficial API wiki](https://artentus.github.io/FactorioApiDoc/auth-api/), (Also, the second website documents an API for downloading Mods if we weren't doing that already, though it only has SHA1's)
