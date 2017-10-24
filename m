From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notify-desktop: init at 0.2.0
Date: Tue, 24 Oct 2017 08:46:04 +0000
Message-ID: <30747.rc146491917@nixpkgs.nixlore.dev>
In-Reply-To: <30747.patch.f832665e10bd@nixpkgs.nixlore.dev>
References: <30747@nixpkgs.nixlore.dev> <30747.patch.f832665e10bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30747#discussion_r146491917
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/notify-desktop/default.nix b/pkgs/tools/misc/notify-desktop/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  buildInputs = [ dbus pkgconfig ];
> +
> +  installPhase = ''mkdir -p $out/bin
> +  install -m 755 bin/notify-desktop $out/bin/notify-desktop'';
> +
> +  meta = with stdenv.lib; {
> +    description = "Little application that lets you send desktop notifications with one command.";

Remove period from end of description. See [8.1. Standard meta-attributes](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes).
