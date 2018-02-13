From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: 1.8.3 -> 1.9.1
Date: Tue, 13 Feb 2018 05:10:28 +0000
Message-ID: <34918.rc167762049@nixpkgs.nixlore.dev>
In-Reply-To: <34918.patch.537181136cb4@nixpkgs.nixlore.dev>
References: <34918@nixpkgs.nixlore.dev> <34918.patch.537181136cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34918#discussion_r167762049
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
> @@ -1,19 +1,26 @@
> [...]
> +  enableParallelBuilds = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "The C based gRPC (C++, Python, Ruby, Objective-C, PHP, C#)";
> +    license = licenses.asl20;
> +    homepage = https://grpc.io/;
> +  };
> +}

I formatted it to try to keep it consistent with what I've seen in most nixpkgs, but if this style is actually preferred/more common I can undo that.
