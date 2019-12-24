From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qpaeq: init at 13.0
Date: Tue, 24 Dec 2019 10:45:19 +0000
Message-ID: <76321.rc361134841@nixpkgs.nixlore.dev>
In-Reply-To: <76321.patch.11a2d3925b9a@nixpkgs.nixlore.dev>
References: <76321@nixpkgs.nixlore.dev> <76321.patch.11a2d3925b9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76321#discussion_r361134841
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/qpaeq.nix b/pkgs/servers/pulseaudio/qpaeq.nix
> @@ -0,0 +1,66 @@
> [...]
> +    '';
> +
> +  preFixup = ''
> +    wrapQtApp $out/bin/qpaeq
> +    '';
> +
> +  meta = {
> +    description = "Sound server for POSIX and Win32 systems";

This is not correct, am I right? Because this package is only qpaeq...

Same goes for the `longDescription`.
