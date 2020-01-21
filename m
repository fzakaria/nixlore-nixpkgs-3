From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleprompter: init at 2.3.4
Date: Tue, 21 Jan 2020 11:06:24 +0000
Message-ID: <78130.rc368938733@nixpkgs.nixlore.dev>
In-Reply-To: <78130@nixpkgs.nixlore.dev>
References: <78130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78130#discussion_r368938733
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/telepromter/default.nix b/pkgs/applications/misc/telepromter/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  desktopItem = makeDesktopItem {
> +     name = "telepromter";
> +     exec = "telepromter";
> +     type = "Application";
> +     desktopName = "Telepromter";
> +  };
> +
> +  meta = {

Consider using ```with stdenv.lib```.
