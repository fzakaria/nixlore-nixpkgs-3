From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Mon, 04 Jan 2021 01:00:35 +0000
Message-ID: <85827.rc551079008@nixpkgs.nixlore.dev>
In-Reply-To: <85827.patch.714c0b924df0@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.patch.714c0b924df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r551079008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
> @@ -0,0 +1,124 @@
> [...]
> +      It's not critical to drop most of these; the primary target is
> +      the vendored fork of Python-2.7.13, which is ~ 55M and over 3200
> +      files, dozens of which get interpreter script patches in fixup.
> +      */
> +      extraPostFetch = ''
> +        #find . -maxdepth 1 -type d | sort
> +        rm -rf Python-2.7.13 benchmarks metrics py-yajl rfc gold web testdata services demo devtools cpp
> +        # find . -maxdepth 1 -type d | sort

```suggestion
        rm -rf Python-2.7.13 benchmarks metrics py-yajl rfc gold web testdata services demo devtools cpp
```

Maybe move this into the commit if it is important for updates.
