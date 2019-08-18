From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] github-desktop: add GitHub Desktop to NixOS
Date: Sun, 18 Aug 2019 00:51:57 +0000
Message-ID: <53637.rc314964530@nixpkgs.nixlore.dev>
In-Reply-To: <53637.patch.678f590cae19@nixpkgs.nixlore.dev>
References: <53637@nixpkgs.nixlore.dev> <53637.patch.678f590cae19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53637#discussion_r314964530
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/github-desktop/default.nix b/pkgs/applications/version-management/github-desktop/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    cp -r ./opt/GitHub\ Desktop $out
> +  '';
> +
> +  runtimeDependencies = [
> +    gnome3.gtk
> +  ];
> +
> +  meta = {

```suggestion
  meta = with stdenv.lib; {
```
