From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-25-macport: init at 25.1-mac-6.0
Date: Mon, 19 Sep 2016 12:06:58 +0000
Message-ID: <18363.rc79376272@nixpkgs.nixlore.dev>
In-Reply-To: <18363.rc78817524@nixpkgs.nixlore.dev>
References: <18363@nixpkgs.nixlore.dev> <18363.rc78817524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18363#discussion_r79376272
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-25/macport-25.1.nix b/pkgs/applications/editors/emacs-25/macport-25.1.nix
> @@ -0,0 +1,90 @@
> [...]
> +  '';
> +
> +  configureFlags = [
> +    "LDFLAGS=-L${ncurses.out}/lib"
> +    "--with-xml2=yes"
> +    "--with-gnutls=yes"
> +    "--with-mac"
> +    "--enable-mac-app=$$out/Applications"

Since this package port is a parallel port of macport-24.5.nix, i think the original author's intention is to reference a shell variable inside configure/make.
