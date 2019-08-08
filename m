From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clj-kondo: init at 2019.07.31-alpha
Date: Thu, 08 Aug 2019 21:15:48 +0000
Message-ID: <66344.rc312246596@nixpkgs.nixlore.dev>
In-Reply-To: <66344.patch.2e234161a700@nixpkgs.nixlore.dev>
References: <66344@nixpkgs.nixlore.dev> <66344.patch.2e234161a700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66344#discussion_r312246596
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clj-kondo/default.nix b/pkgs/development/tools/clj-kondo/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    homepage = https://github.com/borkdude/clj-kondo;
> +    license = licenses.epl10;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ jlesquembre ];
> +  };
> +
> +
> +  buildInputs = [ graalvm8 ]; # graalvm8 (as well as any other jvm) has a hook which form $CLASSPATH containing share/java/*.jar of all dependendencies

You are right, I'll remove it
