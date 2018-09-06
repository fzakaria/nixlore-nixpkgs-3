From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 18:44:38 +0000
Message-ID: <45728.rc215736342@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc215637514@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc215637514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215736342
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

Yes, `$out` is a reference to the pending store path. I think as a shell variable it should still be quoted. I was referring to this discussion: https://github.com/NixOS/nixpkgs/pull/45657#discussion_r212835434
