From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Fri, 31 Aug 2018 02:18:39 +0000
Message-ID: <45638.rc214229686@nixpkgs.nixlore.dev>
In-Reply-To: <45638.patch.d7d7533c1853@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.patch.d7d7533c1853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r214229686
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/incron/default.nix b/pkgs/tools/system/incron/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +    # make install doesn't work because setuid and permissions
> +    # just manually install the binaries instead
> +    cp incrond incrontab $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A daemon which monitors filesystem events and executes commands defined in system and user tables";

Maybe use a shorter description here, for example Debian uses `cron-like daemon which handles filesystem events`.
