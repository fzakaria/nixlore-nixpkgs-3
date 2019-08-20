From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Tue, 20 Aug 2019 17:34:47 +0000
Message-ID: <65480.rc315815585@nixpkgs.nixlore.dev>
In-Reply-To: <65480.rc315802669@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.rc315802669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r315815585
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  # This is kind of ugly, but it works and it'll probably be quicker than to
> +  # bother the author of this program as he's using arch Linux and he'll probably be surprised that we
> +  # modify the prefix of our packages and not using `make DESTDIR= install`.
> +  preInstall = ''
> +    echo grepping for ${qtbase.out} as \$qtbase in install files inside the build directory
> +    grep -l -R ${qtbase.out}/lib/qt- | while read f; do
> +      substituteInPlace $f --replace ${qtbase.out} $out
> +    done || :

You are right, I've had it stayed there from my tests with `nix-shell`.
