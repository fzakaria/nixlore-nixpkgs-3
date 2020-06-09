From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: fix kernel config options
Date: Tue, 09 Jun 2020 10:05:05 +0000
Message-ID: <88946.rc437293801@nixpkgs.nixlore.dev>
In-Reply-To: <88946.rc437208259@nixpkgs.nixlore.dev>
References: <88946@nixpkgs.nixlore.dev> <88946.rc437208259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88946#discussion_r437293801
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -184,6 +184,7 @@ let
>  
>        # needed for ss
>        INET_DIAG         = yes;
> +      INET_TCP_DIAG     = yes;

Yes, it was intentional. `module` doesn't work for `INET_TCP_DIAG` (on the 5.4 kernel, at least):

```
error: option not set correctly: INET_TCP_DIAG (wanted 'm', got 'y')
```

This is the relevant kernel code:
```
config INET_TCP_DIAG
        depends on INET_DIAG
        def_tristate INET_DIAG
```

I'm guessing this happens because when `INET_DIAG` is `yes` then `INET_TCP_DIAG` can't be a module. That said, I don't know exactly where is (or why there is) this restriction, as the `Kconfig` language documentation doesn't seem to say that the `depends on` or `def_tristate` definitions cause this restriction.
