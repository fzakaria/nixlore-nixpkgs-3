From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add Themix GUI theme designer (a.k.a. Oomox) packages
Date: Tue, 27 Apr 2021 01:29:31 +0000
Message-ID: <87054.rc620772396@nixpkgs.nixlore.dev>
In-Reply-To: <87054.patch.76132f05251e@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev> <87054.patch.76132f05251e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054#discussion_r620772396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/themix/gui/unwrapped.nix b/pkgs/applications/misc/themix/gui/unwrapped.nix
> @@ -0,0 +1,67 @@
> [...]
> +        -e "s@Exec=\(oomox-gui\)@Exec=$out/bin/\1@"
> +  '';
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
