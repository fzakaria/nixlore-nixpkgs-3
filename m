From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Sat, 29 Dec 2018 00:59:04 +0000
Message-ID: <51721.rc244435918@nixpkgs.nixlore.dev>
In-Reply-To: <51721.rc244060102@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.rc244060102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r244435918
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  buildInputs = [ gawk ];
> +
> +  configurePhase = "";
> +  postPatch = ''
> +    cd lib
> +  '';
> +  buildPhase = ''

That was my first try, but ran into some impurities. If someone could figure out the right way to patch that process into success, that would be great.
