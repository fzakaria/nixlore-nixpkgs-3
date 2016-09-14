From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-25-macport: init at 25.1-mac-6.0
Date: Wed, 14 Sep 2016 19:13:47 +0000
Message-ID: <18363.rc78817524@nixpkgs.nixlore.dev>
In-Reply-To: <18363@nixpkgs.nixlore.dev>
References: <18363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18363#discussion_r78817524
X-GitHub-Login: LnL7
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

Is the double `$$` intentional?
