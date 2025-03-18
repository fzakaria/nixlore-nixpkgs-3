From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Tue, 18 Mar 2025 10:44:47 +0000
Message-ID: <67576.rc2000736137@nixpkgs.nixlore.dev>
In-Reply-To: <67576.patch.79e6d159bf96@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev> <67576.patch.79e6d159bf96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#discussion_r2000736137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -80,40 +101,57 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      # for docs
> +      gi-docgen
> +
> +      # for tests
> +      desktop-file-utils
> +      dbus
> +    ]
> +    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isLinux [
```
that one is linux only https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/xvfb-run/default.nix#L74
