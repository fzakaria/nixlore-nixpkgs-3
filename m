From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qpaeq: init at 13.0
Date: Thu, 26 Dec 2019 11:55:49 +0000
Message-ID: <76321.rc361440463@nixpkgs.nixlore.dev>
In-Reply-To: <76321.patch.11a2d3925b9a@nixpkgs.nixlore.dev>
References: <76321@nixpkgs.nixlore.dev> <76321.patch.11a2d3925b9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76321#discussion_r361440463
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/qpaeq.nix b/pkgs/servers/pulseaudio/qpaeq.nix
> @@ -0,0 +1,45 @@
> [...]
> +in
> +mkDerivation rec {
> +  pname = "qpaeq";
> +  inherit (pulseaudio) version src;
> +
> +  buildInputs = [
> +    (
> +      (python3.withPackages(ps: with ps; [ pyqt5 dbus-python sip ]))

Does not `pyqt5` already propagate compatible `sip`?
