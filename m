From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: init at 3.1
Date: Tue, 28 Mar 2017 19:38:18 +0000
Message-ID: <22098.rc108517765@nixpkgs.nixlore.dev>
In-Reply-To: <22098.rc108480408@nixpkgs.nixlore.dev>
References: <22098@nixpkgs.nixlore.dev> <22098.rc108480408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22098#discussion_r108517765
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -0,0 +1,261 @@
> [...]
> +  buildPhase = ''${builder}'';
> +
> +  dontStrip = true;
> +
> +  installPhase = ''
> +    mkdir -p $out
> +
> +    # Extract the generated tarball into the store

I wouldn't go so far as to say it /has/ to generate a tarball, but it's the best I could find for installing all the bits neatly.  Unfortunately given the very long build time this is a bit tainted by being satisfied with what works vs trying other things.  I agree it's unfortunate, for sure.
