From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshguard + service: init at 2.0.0
Date: Fri, 10 Mar 2017 13:43:11 +0000
Message-ID: <23697.rc105398083@nixpkgs.nixlore.dev>
In-Reply-To: <23697.patch.20a5b5beadef@nixpkgs.nixlore.dev>
References: <23697@nixpkgs.nixlore.dev> <23697.patch.20a5b5beadef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23697#discussion_r105398083
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sshguard/default.nix b/pkgs/tools/security/sshguard/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    longDescription = ''
> +      SSHGuard can read log messages from various input sources. Log messages are parsed, line-by-line, for recognized patterns.
> +      If an attack, such as several login failures within a few seconds, is detected, the offending IP is blocked.
> +    '';
> +    homepage = https://sshguard.net;
> +    license = stdenv.lib.licenses.bsd3;
> +    maintainers = [ maintainers.sargon ];
> +    platforms = stdenv.lib.platforms.all;

You don't need to rewrite `stdenv.lib` for licence and platforms.
Also on platforms : you are explicitly building for `iptables` backend so it won't work on Darwin.
