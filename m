From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Mon, 31 Aug 2026 03:30:14 +0000
Message-ID: <555814.rc3891514883@nixpkgs.nixlore.dev>
In-Reply-To: <555814.patch.a96cc52c2bcd@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev> <555814.patch.a96cc52c2bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#discussion_r3891514883
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260831033014.7Q-d4lhYiYTicIHB0sLDxmVYf3X_EUtm2rG_TNfbye0@z>

> diff --git a/pkgs/by-name/t3/t3code-cli/unwrapped.nix b/pkgs/by-name/t3/t3code-cli/unwrapped.nix
> @@ -1,57 +1,55 @@
> [...]
>    pnpm_11,
>    pnpmConfigHook,
>    pnpmBuildHook,
>    cacert,
> +  # Build the Electron desktop workspace in addition to the server. The
> +  # desktop package overrides this; the server-only build skips that
> +  # workspace entirely.
> +  enableDesktop ? true,

this should be set to false as it was before, be careful.

```suggestion
  enableDesktop ? false,
```

the comment is a bit too much, i would propsoe remove it or make it simpler
`Only the server cli is enable by default`
or something like that, but still is like redundant, the code is pretty clear by itself
