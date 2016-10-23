From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-zoom: init at 4.1.0
Date: Sun, 23 Oct 2016 15:33:43 +0000
Message-ID: <19799.rc84598218@nixpkgs.nixlore.dev>
In-Reply-To: <19799.rc84596631@nixpkgs.nixlore.dev>
References: <19799@nixpkgs.nixlore.dev> <19799.rc84596631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19799#discussion_r84598218
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ruby-zoom/default.nix b/pkgs/tools/text/ruby-zoom/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +  lockfile = ./Gemfile.lock;
> +  gemset = ./gemset.nix;
> +
> +  meta = with lib; {
> +    description = "Quickly open CLI search results in your favorite editor!";
> +    homepage    = https://gitlab.com/mjwhitta/zoom;
> +    license     = with licenses; gpl3;
> +    platforms   = platforms.unix;

Yes. I have added myself as the maintainer for this package.

I have already tried adding ncurses as the build input but it gives me the same failure.  Please see the second commit below. I hope I am doing it correctly. 

Do I need to modify gem sources to point to the installed location of ncurses?
