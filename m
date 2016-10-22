From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost headers: not recognized as "system"
Date: Sat, 22 Oct 2016 13:54:12 +0000
Message-ID: <15931.c255529728@nixpkgs.nixlore.dev>
In-Reply-To: <15931@nixpkgs.nixlore.dev>
References: <15931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15931#issuecomment-255529728
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about doing something similar to what is suggested [here](http://stackoverflow.com/questions/8487986/file-macro-shows-full-path)? E.g., add `#define __NIX_FILE__`  that drops `/nix/store/.../` part of the path, and then replace all the occurrences of `__FILE__` with `__NIX_FILE__` in boost headers. Surely, this is more invasive approach, but it lacks the annoying side effect.

Another alternative is to make the `#line` fixup an optional default, so that it could be disabled in the development environment.
