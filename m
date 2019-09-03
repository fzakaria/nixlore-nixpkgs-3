From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlrobs: init at tip
Date: Tue, 03 Sep 2019 09:07:35 +0000
Message-ID: <67897.rc320166902@nixpkgs.nixlore.dev>
In-Reply-To: <67897.patch.ab5502241782@nixpkgs.nixlore.dev>
References: <67897@nixpkgs.nixlore.dev> <67897.patch.ab5502241782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67897#discussion_r320166902
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/wlrobs.nix b/pkgs/applications/video/obs-studio/wlrobs.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, fetchhg, obs-studio, wayland }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "wlrobs";
> +  version = "82e2b93c6f662dfd9d69f7826c0096bef585c3ae";
> +  src = fetchhg {
> +    url = "https://hg.sr.ht/~scoopta/wlrobs";
> +    rev = "${version}";

```suggestion
    rev = version;
```
