From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stig: init at 0.10.1a0
Date: Sat, 24 Aug 2019 15:23:27 +0000
Message-ID: <67233.rc317365003@nixpkgs.nixlore.dev>
In-Reply-To: <67233.rc317353858@nixpkgs.nixlore.dev>
References: <67233@nixpkgs.nixlore.dev> <67233.rc317353858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67233#discussion_r317365003
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/stig/default.nix b/pkgs/applications/networking/p2p/stig/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "urwidtrees>=1.0.3dev0" "urwidtrees"
> +  '';
> +
> +  propagatedBuildInputs = [

I think it does. `propagatedBuildInputs`  should be equivalent to `buildInput`, with the only difference being that `propagated` also adds the packages as a dependency to all reverse-dependencies. Not entirely sure if there is other special casing, you'd have to try. Usually you use `propagated` for python libraries since the dependencies need to be propagated all the way up to the final python environment. The same is not the case for applications.
