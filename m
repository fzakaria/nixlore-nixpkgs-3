From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa fails to (cross-)compile
Date: Wed, 27 May 2020 02:56:43 +0000
Message-ID: <88961.c634397276@nixpkgs.nixlore.dev>
In-Reply-To: <88961@nixpkgs.nixlore.dev>
References: <88961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88961#issuecomment-634397276
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer but `wayland-scanner` is a possibly-build-specific dev tool (#51176), so I think it shouldn't be using `PKG_CONFIG_PATH_FOR_BUILD` for this in the first place. Even if the native `wayland-scanner` really does work, I'd like to do the `g-i` thing as planned for #88222 where we combine the tools and the rest of the package in a wrapper with a patched pc file.
