From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: enable __structuredAttrs
Date: Sun, 05 Apr 2020 15:33:16 +0000
Message-ID: <72074.c609435309@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074#issuecomment-609435309
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have purposefully avoided that, I'd prefer keeping env.* vars consistently scalar types. If necessary people can themselves build lists and `toString` it before passing it to the `env` attrs. They then should be aware that there is no special handling of arg splitting etc in `env`.
