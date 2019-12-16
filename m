From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/misc/mosquitto-go-auth: init at 0.2.0
Date: Mon, 16 Dec 2019 16:23:34 +0000
Message-ID: <60376.rc358329590@nixpkgs.nixlore.dev>
In-Reply-To: <60376.patch.1c711ac46dd8@nixpkgs.nixlore.dev>
References: <60376@nixpkgs.nixlore.dev> <60376.patch.1c711ac46dd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60376#discussion_r358329590
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/mosquitto-go-auth/default.nix b/pkgs/misc/mosquitto-go-auth/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  buildInputs = with pkgs; [
> +    mosquitto
> +  ];
> +
> +  outputs = [ "out" ];
> +
> +  dontRenameImports = true;
> +  allowGoReference = true;

Whether this will be needed or not if you'll switch to `buildGoModule`, could you at least explain in a comment why do these two are needed?
