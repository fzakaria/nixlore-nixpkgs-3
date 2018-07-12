From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: 3.4.3 -> 3.6.1
Date: Thu, 12 Jul 2018 21:08:46 +0000
Message-ID: <43430.c404651448@nixpkgs.nixlore.dev>
In-Reply-To: <43430@nixpkgs.nixlore.dev>
References: <43430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43430#issuecomment-404651448
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, for some reason this TLS connection does not succeed in Erlang 19, but it does in Erlang 20.

Does anyone know if there's a reason for the default Erlang in Nix still being at 19?

**Edit**: It may be time to resume tomorrow, by now my local `rebar3` doesn't work anymore :)

**Second edit**: With some [surgery](https://gist.github.com/tazjin/53a13774a90f2e74d5f1b266766998e6) to get a local nix-shell with `erlangR20` and `rebar3-open` being used for `buildRebar3` I got `hex2nix` working in a shell after pinning `ibrowse` to `4.2.2`. This may also be related to cmullaparthi/ibrowse#160. The package list generation is now running ...

**Third edit**: FWIW, the actual issue that I ran into here was with `ibrowse` and I submitted a fix at cmullaparthi/ibrowse#163. Package generation is still running and will probably take quite a while with the very aggressive anti-ratelimit settings - I'll leave it running over night.
