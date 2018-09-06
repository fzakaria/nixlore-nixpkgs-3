From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 14:03:20 +0000
Message-ID: <45728.rc215637514@nixpkgs.nixlore.dev>
In-Reply-To: <45728.patch.a8efe614123e@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.patch.a8efe614123e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215637514
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -704,6 +706,57 @@ overrides = super: self: rec {
> [...]
> +  name = "exemplary-weechat-script";
> +  src = fetchurl {
> +    url = "https://scripts.tld/your-scripts.tar.gz";
> +    sha256 = "...";
> +  };
> +  passthru.scripts = [ "foo.py" "bar.lua" ];
> +  installPhase = ''
> +    mkdir $out/share

I would prefer those variables quoted, although there was some contoversy about that. So I won't insist on it.
Also applies to other files changed here.
