From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Initial VDR integration
Date: Fri, 21 Dec 2018 13:19:12 +0000
Message-ID: <32050.rc243578690@nixpkgs.nixlore.dev>
In-Reply-To: <32050.patch.856ffb567c63@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev> <32050.patch.856ffb567c63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050#discussion_r243578690
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vdr/wrapper.nix b/pkgs/applications/video/vdr/wrapper.nix
> @@ -0,0 +1,21 @@
> +{ symlinkJoin, lib, makeWrapper, vdr, plugins ? [] }:
> +symlinkJoin {
> +
> +  name = "vdr-with-plugins-${(builtins.parseDrvName vdr.name).version}";
> +
> +  paths = [ vdr ] ++ plugins;
> +
> +  buildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
