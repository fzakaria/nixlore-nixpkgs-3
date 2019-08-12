From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: assemble all `fetchurlBoot` uses in overrides to `fetchurl`
Date: Mon, 12 Aug 2019 23:33:10 +0000
Message-ID: <56067.c520632383@nixpkgs.nixlore.dev>
In-Reply-To: <56067@nixpkgs.nixlore.dev>
References: <56067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56067#issuecomment-520632383
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @oxij You write:
>
> ```
>       # On darwin, libkrb5 needs bootstrap_cmds which would require
>       # converting many packages to fetchurl_boot to avoid evaluation cycles.
>       gssSupport = !stdenv.isDarwin && !stdenv.hostPlatform.isWindows;
> ```

That was introduced in c303047032c44927402cb85a4f2a8094230594ed by @vcunat. (`git log -p -S 'On darwin, libkrb5 needs bootstrap_cmds which would require'`)

> The comment talks only about darwin, but there's also this part about Windows.
>
> Why does `hostPlatform.isWindows` also disable it?

I took that from the corresponding line of `pkgs/tools/networking/curl/default.nix` to keep the value of that parameter on Windows.

Now that I think about it, #66506 should probably do

```diff
-      # On darwin, libkrb5 needs bootstrap_cmds which would require
-      # converting many packages to fetchurl_boot to avoid evaluation cycles.
-      gssSupport = !stdenv.isDarwin && !stdenv.hostPlatform.isWindows;
+      gssSupport = !stdenv.isDarwin || old.gssSupport;
```
