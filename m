From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svaba: init at 1.1.0
Date: Thu, 31 Oct 2019 04:36:22 +0000
Message-ID: <72326.rc340957216@nixpkgs.nixlore.dev>
In-Reply-To: <72326.rc340956644@nixpkgs.nixlore.dev>
References: <72326@nixpkgs.nixlore.dev> <72326.rc340956644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72326#discussion_r340957216
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/svaba/default.nix b/pkgs/applications/science/biology/svaba/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  buildInputs = [ zlib bzip2 lzma ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm555 src/svaba/svaba $out/bin/svaba
> +    runHook postInstal
> +  '';

disregard, autoconfHook, doesn't add anything in this case.
