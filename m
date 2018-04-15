From: "andreivolt" <andreivolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lumo: init at 1.8
Date: Sun, 15 Apr 2018 20:17:56 +0000
Message-ID: <38619.rc181595518@nixpkgs.nixlore.dev>
In-Reply-To: <38619.rc179962654@nixpkgs.nixlore.dev>
References: <38619@nixpkgs.nixlore.dev> <38619.rc179962654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38619#discussion_r181595518
X-GitHub-Login: andreivolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/lumo.nix b/pkgs/development/interpreters/clojure/lumo.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildPhase = ''
> +     # remove audible build notifications
> +     sed -i '/notify :audible true/d' build.boot
> +
> +     mkdir boot_home m2_home
> +
> +     BOOT_HOME=boot_home BOOT_LOCAL_REPO=m2_home \
> +       boot release

my bad, thanks for the feedback, unfortunately the build process seems quite complicated and there doesn't seem be any `npm2nix` equivalent for Java/Boot projects...
