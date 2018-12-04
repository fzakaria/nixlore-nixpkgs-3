From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: keras.weights: init at 2018-08-06
Date: Tue, 04 Dec 2018 04:42:38 +0000
Message-ID: <50679.rc238528220@nixpkgs.nixlore.dev>
In-Reply-To: <50679.rc238370176@nixpkgs.nixlore.dev>
References: <50679@nixpkgs.nixlore.dev> <50679.rc238370176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50679#discussion_r238528220
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/weights/keras/common.nix b/pkgs/applications/science/machine-learning/weights/keras/common.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +  installPhase = ''
> +    ln -s "${src}" "$out"
> +  '';
> +  phases = [ "installPhase" ];
> +  meta = with stdenvNoCC.lib; {
> +    homepage = "https://github.com/keras-team/keras-applications";
> +    description = "Keras ${name} weights";

What were you not sure about?
