From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forked-daapd: init at 27.2
Date: Sat, 10 Oct 2020 10:07:29 +0000
Message-ID: <85550.rc502773240@nixpkgs.nixlore.dev>
In-Reply-To: <85550.patch.ba5657f53ae3@nixpkgs.nixlore.dev>
References: <85550@nixpkgs.nixlore.dev> <85550.patch.ba5657f53ae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85550#discussion_r502773240
X-GitHub-Login: prusnak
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

```suggestion
stdenv.mkDerivation {
  pname = "forked-daapd";
  version = "27.2";
```
