From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: init at 3.1
Date: Wed, 29 Mar 2017 00:22:56 +0000
Message-ID: <22098.rc108568882@nixpkgs.nixlore.dev>
In-Reply-To: <22098.rc108561465@nixpkgs.nixlore.dev>
References: <22098@nixpkgs.nixlore.dev> <22098.rc108561465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22098#discussion_r108568882
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -0,0 +1,264 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "The Swift Programming Language";
> +    homepage = "https://github.com/apple/swift";
> +    maintainers = with maintainers; [ jb55 dtzWill ];
> +    license = licenses.asl20;
> +    platforms = platforms.linux;

Nope! But since, for example, the current buildPhase explicitly refers to the linux build configuration I'm pretty sure it won't work :(.  Hopefully it's not too much trouble to make it work on Darwin, but I really don't know.
