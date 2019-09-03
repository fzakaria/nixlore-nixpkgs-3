From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-chromecast: init at 0.0.11
Date: Tue, 03 Sep 2019 23:27:28 +0000
Message-ID: <65447.rc320518335@nixpkgs.nixlore.dev>
In-Reply-To: <65447.rc307970829@nixpkgs.nixlore.dev>
References: <65447@nixpkgs.nixlore.dev> <65447.rc307970829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65447#discussion_r320518335
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/go-chromecast/default.nix b/pkgs/applications/video/go-chromecast/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +buildGoModule rec {
> +  pname = "go-chromecast";
> +  version = "0.0.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "vishen";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";

FWIW if upstream has a /branch/ by this name ("v0.0.11") this may do the wrong thing.  Not very likely here, but I've seen this cause breakage elsewhere which is why I started specifying `refs/tags/TAG` explicitly.  I'm happy with the change, but they're not quite the same :3.
