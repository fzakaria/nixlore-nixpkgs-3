From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qpaeq: init at 13.0
Date: Fri, 27 Dec 2019 05:28:50 +0000
Message-ID: <76321.rc361584701@nixpkgs.nixlore.dev>
In-Reply-To: <76321.patch.11a2d3925b9a@nixpkgs.nixlore.dev>
References: <76321@nixpkgs.nixlore.dev> <76321.patch.11a2d3925b9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76321#discussion_r361584701
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/qpaeq.nix b/pkgs/servers/pulseaudio/qpaeq.nix
> @@ -0,0 +1,51 @@
> [...]
> +mkDerivation rec {
> +  pname = "qpaeq";
> +  inherit (pulseaudio) version src;
> +
> +  buildInputs = [
> +    (
> +      (python3.withPackages(ps: with ps; [ pyqt5 dbus-python sip ]))
> +      .override(args: { ignoreCollisions = true; })

I do not like this. Where does the colision occur and can we fix it? Otherwise a comment would be in order.
