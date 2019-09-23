From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xprite-editor: init at 2019-09-22
Date: Mon, 23 Sep 2019 15:08:11 +0000
Message-ID: <69273.rc327169866@nixpkgs.nixlore.dev>
In-Reply-To: <69273.patch.dfbbdfd387cb@nixpkgs.nixlore.dev>
References: <69273@nixpkgs.nixlore.dev> <69273.patch.dfbbdfd387cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69273#discussion_r327169866
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xprite-editor/default.nix b/pkgs/tools/misc/xprite-editor/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "xprite-editor-unstable";
> +  version = "2019-09-22";
> +
> +  src = fetchFromGitHub {
> +    owner = "rickyhan";
> +    repo = "xprite-editor";
> +    rev = "7f899dff982642927024540e4bafd74e4ea5e52a";
> +    sha256 = "1yp9zagli69rs0qwbwlk7fk0f9hzir69vh8xrlzp1jb65mmbmxm4";

it produces a different hash on Linux and darwin because the repository has a [unicode fiilename](https://github.com/rickyhan/xprite-editor/blob/7f899dff982642927024540e4bafd74e4ea5e52a/config/palettes/Sweet%20Guaraná.hex). I'm going to fix it later.
