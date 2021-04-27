From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add Themix GUI theme designer (a.k.a. Oomox) packages
Date: Tue, 27 Apr 2021 01:27:23 +0000
Message-ID: <87054.rc620770884@nixpkgs.nixlore.dev>
In-Reply-To: <87054.patch.76132f05251e@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev> <87054.patch.76132f05251e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054#discussion_r620770884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/themix/gui/unwrapped.nix b/pkgs/applications/misc/themix/gui/unwrapped.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Plugin-based theme designer GUI for desktop/console environments";
> +    inherit (src.meta) homepage;

```suggestion
    homepage = "https://github.com/themix-project/oomox";
```
