From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stig: init at 0.10.1a0
Date: Sat, 24 Aug 2019 10:58:00 +0000
Message-ID: <67233.rc317353858@nixpkgs.nixlore.dev>
In-Reply-To: <67233.patch.a440dfa1cf79@nixpkgs.nixlore.dev>
References: <67233@nixpkgs.nixlore.dev> <67233.patch.a440dfa1cf79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67233#discussion_r317353858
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

Do these really need to be propagated? For an end-user application, that is probably not necessary.
