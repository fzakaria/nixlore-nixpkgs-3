From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xst: init at 0.7.1
Date: Tue, 11 Jul 2017 15:33:40 +0000
Message-ID: <27289.rc126725963@nixpkgs.nixlore.dev>
In-Reply-To: <27289.rc126547067@nixpkgs.nixlore.dev>
References: <27289@nixpkgs.nixlore.dev> <27289.rc126547067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27289#discussion_r126725963
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/st/xst.nix b/pkgs/applications/misc/st/xst.nix
> @@ -0,0 +1,34 @@
> [...]
> +, patches ? [], extraLibs ? []}:
> +
> +with stdenv.lib;
> +
> +let
> +  version = "0.7.1";
> +  name = "xst-${version}";
> +  patches' = if patches == null then [] else patches;

The question is, is `patches` really necessary?
You can always use:

```
xst.overrideDerivation (old: {
  patches = [ ./fancy.patch ];
})
```

in packagesOverrides or directly in `systemPackages`. 

Same for `extraLibs`:

```
xst.overrideDerivation (old: {
  buildInputs = [ libfancy ] ++ old.buildInputs;
})
```
