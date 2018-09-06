From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 16:48:56 +0000
Message-ID: <45728.rc215699385@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc215637514@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc215637514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215699385
X-GitHub-Login: Ma27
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

Admittedly I've never seen this pattern. Furthermore it's IIRC documented in Nixpkgs (or even Nix?), that `$out` exists as reference to the pending store path.

As you mention "some controversy about that", would you mind sending me the link to the discussion? I don't think that this is needed, but I'd like to see the arguments of both sides :)
