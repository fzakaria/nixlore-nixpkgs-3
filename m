From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ursadb: init at v1.2.0
Date: Thu, 02 Apr 2020 18:11:16 +0000
Message-ID: <83905.rc402514525@nixpkgs.nixlore.dev>
In-Reply-To: <83905.patch.5160beb88661@nixpkgs.nixlore.dev>
References: <83905@nixpkgs.nixlore.dev> <83905.patch.5160beb88661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83905#discussion_r402514525
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ursadb/default.nix b/pkgs/servers/ursadb/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    mkdir -p $out/bin
> +    cp ursadb $out/bin/
> +    cp ursadb_new $out/bin/
> +    cp ursadb_trim $out/bin/
> +  '';
> +
> +  buildInputs = [
> +    cmake

cmake should be moved to `nativeBuildInputs`, since it is only needed at compile time.
