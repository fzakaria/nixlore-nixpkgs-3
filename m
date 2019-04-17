From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weston: 5.0.0 -> 6.0.0
Date: Wed, 17 Apr 2019 20:29:53 +0000
Message-ID: <58522.rc276420672@nixpkgs.nixlore.dev>
In-Reply-To: <58522.patch.976b37d11086@nixpkgs.nixlore.dev>
References: <58522@nixpkgs.nixlore.dev> <58522.patch.976b37d11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58522#discussion_r276420672
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
> @@ -1,44 +1,50 @@
> [...]
> +    "-Dweston-launch=true"
> +    "-Dremoting=false" # TODO
> +    "-Dsimple-dmabuf-drm=auto"
> +    "-Dtest-junit-xml=false"
> +    #"--enable-clients"
> +    #"--disable-setuid-install" # prevent install target to chown root weston-launch, which fails
> +    "-Dbackend-drm-screencast-vaapi=${boolToString (vaapi != null)}"
> +  ] ++ stdenv.lib.optionals (xwayland != null) [

```suggestion
  ] ++ optionals (xwayland != null) [
```
