From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sympow: init at 1.018.1
Date: Fri, 20 Apr 2018 08:26:28 +0000
Message-ID: <38804.rc182979351@nixpkgs.nixlore.dev>
In-Reply-To: <38804.rc182095530@nixpkgs.nixlore.dev>
References: <38804@nixpkgs.nixlore.dev> <38804.rc182095530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38804#discussion_r182979351
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/sympow/default.nix b/pkgs/development/libraries/science/math/sympow/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  configurePhase = ''
> +    ./Configure # doesn't take any options

Alright that makes sense. Is there a reason `configurePhase` etc. are not defined somewhat like this:

```
configurePhase() { 
	runHook preConfigure
	if [[ -n "$configurePhase" ]]; then
		eval "$configurePhase";
	else
		# what the default configure phase does
	fi
	runHook postConfigure
}
```

That would remove this necessary boiler plate and would remove confusion about how to execut phases when using `nix-shell.
