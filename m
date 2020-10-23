From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forked-daapd: init at 27.2
Date: Fri, 23 Oct 2020 03:19:07 +0000
Message-ID: <85550.rc510571422@nixpkgs.nixlore.dev>
In-Reply-To: <85550.rc502773240@nixpkgs.nixlore.dev>
References: <85550@nixpkgs.nixlore.dev> <85550.rc502773240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85550#discussion_r510571422
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/forked-daapd/default.nix b/pkgs/servers/forked-daapd/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  spotifySupport ? false, libspotify ? null
> +}:
> +
> +let
> +  version = "27.2";
> +  name = "forked-daapd";
> +in stdenv.mkDerivation {
> +  inherit name;

It also needs to be a recursive attrset:

```
stdenv.mkDerivation rec {
```
