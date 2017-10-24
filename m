From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theft: init at 0.4.3
Date: Tue, 24 Oct 2017 15:01:37 +0000
Message-ID: <30568.rc146590007@nixpkgs.nixlore.dev>
In-Reply-To: <30568.rc145629970@nixpkgs.nixlore.dev>
References: <30568@nixpkgs.nixlore.dev> <30568.rc145629970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30568#discussion_r146590007
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/theft/default.nix b/pkgs/development/libraries/theft/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs = [ ];
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +  postInstall = ''
> +      install -m644 vendor/greatest.h $out/include/
> +    '';
> +  
> +  meta = {

It's pretty subjective, so no, not a requirement. I however, find it easier to read.
