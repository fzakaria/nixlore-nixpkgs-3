From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Fri, 25 Dec 2015 18:58:15 +0000
Message-ID: <11798.c167258263@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-167258263
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually a bit trickier than I anticipated. First, the straightforward idea of just using, e.g., `@coreutils@` in the shell scripts to work with `substituteAll` doesn't work as `cc-wrapper` has a `nativeTools` parameter that can cause that variable to not be defined. So I tweaked that a bit as you can see in the new patches, but it still doesn't work; here's the error I get after a while

```
building path(s) ‘/nix/store/i8lvwn55nbynswx6wdsvw4bvj8aw0scg-stdenv-darwin’
output ‘/nix/store/i8lvwn55nbynswx6wdsvw4bvj8aw0scg-stdenv-darwin’ is not allowed to refer to path ‘/nix/store/7l8l3sp3wk0idx0191qhn4hvdvx0wznq-bootstrap-tools’
error: build of ‘/nix/store/fxsahfv1352licgp95mhwgip109cvj27-stdenv-darwin.drv’ failed
```

Perhaps one of the more experienced darwin folks (e.g. @copumpkin @shlevy @gridaphobe @pikajude ) might suggest a fix. I can work at it, but it's a slog.
