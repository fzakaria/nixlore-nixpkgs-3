From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opl3bankeditor, opn2bankeditor: init
Date: Sun, 10 Feb 2019 19:59:20 +0000
Message-ID: <53662.rc255352851@nixpkgs.nixlore.dev>
In-Reply-To: <53662.rc255352620@nixpkgs.nixlore.dev>
References: <53662@nixpkgs.nixlore.dev> <53662.rc255352620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53662#discussion_r255352851
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/opl3bankeditor/opn2bankeditor.nix b/pkgs/tools/audio/opl3bankeditor/opn2bankeditor.nix
> @@ -0,0 +1,18 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0blcvqfj1yj6cmm079aw4jdzv3066jxqy9krp268i6cl2b3bmwvw";
> +    fetchSubmodules = true;
> +  };
> +
> +  postFixup = ''
> +    install -Dm755 opn2_bank_editor $out/bin/opn2_bank_editor

@etu Yes, it installs icons, desktop item and translations. Missing binary is a bug and that will be fixed with next release, at which I remove that stage. Moved to postInstall, thanks!
