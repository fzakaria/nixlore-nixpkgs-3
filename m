From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bookworm doesnt compile
Date: Thu, 16 Jan 2020 17:36:55 +0000
Message-ID: <77681.c575262728@nixpkgs.nixlore.dev>
In-Reply-To: <77681@nixpkgs.nixlore.dev>
References: <77681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77681#issuecomment-575262728
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bookworm doesn't compile because `unar` is broken because of https://github.com/NixOS/nixpkgs/issues/76927.
The actual error message is from `gnustep.base` 
```
configure: error: C compiler cannot create executables
See `config.log' for more details
**builder for '/nix/store/1xm3z9jjdpx0bmn4havss1ryz92f4x35-gnustep-base-1.26.0.drv' failed with exit code 77**
cannot build derivation '/nix/store/149mc9l2n2zcapaf7mvz6gx9fn4b8c9i-unar-1.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pqvipj4hllgdym5kidk922gfkwxvgjin-bookworm-unstable-2018-11-19.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pqvipj4hllgdym5kidk922gfkwxvgjin-bookworm-unstable-2018-11-19.drv' failed
```
