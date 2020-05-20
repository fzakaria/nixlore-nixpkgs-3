From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expose gcov, gcc-ar, gcc-ranlib and others gcc tools in gcc-wrapper (fixes #86272)
Date: Wed, 20 May 2020 10:08:24 +0000
Message-ID: <88202.c631379497@nixpkgs.nixlore.dev>
In-Reply-To: <88202@nixpkgs.nixlore.dev>
References: <88202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88202#issuecomment-631379497
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. I didn't know that there was a similar issue in binutils and it was already solved. I like the solution with priorities more than symlinking, because it doesn't require enumerating all the programs. In theory it may work properly even if new commands are added/removed.

Looks like what is needed is:
1. Whenever gcc wrapper is installed, install also unwrapped gcc. After quick searching I see this can be done by using nix-support/propagated-user-env-packages.
2. Somehow assign priorities (meta.priority) so wrapped gcc has higher priority then unwrapped.

I'm afraid I don't quite understand how these priorities work for bintuils. In pkgs/development/tools/misc/binutils/default.nix I see this line:
```
    /* Give binutils a lower priority than gcc-wrapper to prevent a
       collision due to the ld/as wrappers/symlinks in the latter. */
    priority = 10;
```

Ok, 10 is priority for unwrapped binutils. But then in pkgs/build-support/bintools-wrapper/default.nix (as I understand wrapper for bintuils) we have this:
```
  meta =
    let bintools_ = if bintools != null then bintools else {}; in
    (if bintools_ ? meta then removeAttrs bintools.meta ["priority"] else {}) //
    { description =
        stdenv.lib.attrByPath ["meta" "description"] "System binary utilities" bintools_
        + " (wrapper script)";
      priority = 10;
  } // optionalAttrs useMacosReexportHack {
    platforms = stdenv.lib.platforms.darwin;
  };
```

So the priority is set to 10 too. I think I don't quite understand how wrapped bintutils get higher priority than unwrapped.
