From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] howl: init at 0.5.3
Date: Sat, 06 Oct 2018 20:55:23 +0000
Message-ID: <47979.rc223193558@nixpkgs.nixlore.dev>
In-Reply-To: <47979.patch.6cc84ed1e484@nixpkgs.nixlore.dev>
References: <47979@nixpkgs.nixlore.dev> <47979.patch.6cc84ed1e484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47979#discussion_r223193558
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/howl/default.nix b/pkgs/applications/editors/howl/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "0.5.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/howl-editor/howl/releases/download/0.5.3/howl-0.5.3.tgz";
> +    sha256 = "0gnc8vr5h8mwapbcqc1zr9la62rb633awyqgy8q7pwjpiy85a03v";
> +  };
> +
> +  sourceRoot = "./${name}/src";

Please don't use `${name}` here. The `name` attribute is a nix package implemtation detail and only happens to use the same format as the folder name. If the nix name changes in the future for some reason, that would lead to confusing errors.
