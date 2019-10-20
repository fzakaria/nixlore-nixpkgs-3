From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waon: init at 0.11
Date: Sun, 20 Oct 2019 20:08:54 +0000
Message-ID: <71462.rc336794876@nixpkgs.nixlore.dev>
In-Reply-To: <71462.rc336794047@nixpkgs.nixlore.dev>
References: <71462@nixpkgs.nixlore.dev> <71462.rc336794047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71462#discussion_r336794876
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/waon/default.nix b/pkgs/applications/audio/waon/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  installPhase = ''
> +    install -Dt $out/bin waon pv gwaon
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A Wave-to-Notes transcriber";
> +    homepage = https://kichiki.github.io/WaoN/;

We don't have a style guide requirement for this, and I'm yet to see anyone calling for deprecation of this syntax. At most, I'd drop the trailing slash for style reasons.
