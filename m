From: "kquick" <kquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theft: init at 0.4.3
Date: Thu, 19 Oct 2017 17:08:12 +0000
Message-ID: <30568.rc145763390@nixpkgs.nixlore.dev>
In-Reply-To: <30568.rc145629970@nixpkgs.nixlore.dev>
References: <30568@nixpkgs.nixlore.dev> <30568.rc145629970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30568#discussion_r145763390
X-GitHub-Login: kquick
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

Understood, but are you indicating this as a helpful hint, or is this a requirement for acceptance of this package?  If it's not required, my preference would be for the current explicit form, but I will make this change if required.
