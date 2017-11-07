From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: init at 1.0.35
Date: Tue, 07 Nov 2017 02:49:26 +0000
Message-ID: <31335.rc149261485@nixpkgs.nixlore.dev>
In-Reply-To: <31335.rc149239398@nixpkgs.nixlore.dev>
References: <31335@nixpkgs.nixlore.dev> <31335.rc149239398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31335#discussion_r149261485
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +      # Fix the desktop link
> +      substituteInPlace $out/share/applications/signal-desktop.desktop \
> +        --replace /opt/Signal/signal-desktop $out/bin/signal-desktop
> +    '';
> +
> +    meta = {
> +      description = "Signal messenger for the desktop.";

I used what you had for the description in your PR.
