From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] molly-guard: init at 0.6.3
Date: Sat, 29 Oct 2016 03:43:31 +0000
Message-ID: <19942.rc85633106@nixpkgs.nixlore.dev>
In-Reply-To: <19942.rc85527582@nixpkgs.nixlore.dev>
References: <19942@nixpkgs.nixlore.dev> <19942.rc85527582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19942#discussion_r85633106
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/molly-guard/default.nix b/pkgs/os-specific/linux/molly-guard/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Attempts to prevent you from accidentally shutting down or rebooting machines";
> +    homepage    = https://anonscm.debian.org/git/collab-maint/molly-guard.git/;
> +    license     = licenses.artistic2;
> +    platforms   = platforms.linux;
> +    maintainers = [ ];
> +    priority    = -10;

In fact it is because  the commands listed in the `postFixup` hook conflict with the ones that are currently provided by systemd.
