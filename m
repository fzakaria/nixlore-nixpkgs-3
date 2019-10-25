From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-checkup: init at 0.2.0
Date: Fri, 25 Oct 2019 12:54:01 +0000
Message-ID: <71919.rc339036757@nixpkgs.nixlore.dev>
In-Reply-To: <71919.patch.8ceaf5002867@nixpkgs.nixlore.dev>
References: <71919@nixpkgs.nixlore.dev> <71919.patch.8ceaf5002867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71919#discussion_r339036757
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/checkup.nix b/pkgs/tools/security/pass/extensions/checkup.nix
> @@ -0,0 +1,34 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    install -D -m755 checkup.bash $out/lib/password-store/extensions/checkup.bash
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A pass extension to check against the Have I been pwned API to see if your passwords are publicly leaked or not.";

Shouldn't be a period at the end here.
