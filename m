From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnist: init at 2018-11-16
Date: Tue, 27 Nov 2018 13:49:53 +0000
Message-ID: <50448.rc236670030@nixpkgs.nixlore.dev>
In-Reply-To: <50448.patch.9572ebe3b8a6@nixpkgs.nixlore.dev>
References: <50448@nixpkgs.nixlore.dev> <50448.patch.9572ebe3b8a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50448#discussion_r236670030
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/machine-learning/mnist/default.nix b/pkgs/data/machine-learning/mnist/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      mkdir -p "$out"
> +      ln -s "${srcs.train-images}" "$out/${srcs.train-images.name}"
> +      ln -s "${srcs.train-labels}" "$out/${srcs.train-labels.name}"
> +      ln -s "${srcs.test-images}" "$out/${srcs.test-images.name}"
> +      ln -s "${srcs.test-labels}" "$out/${srcs.test-labels.name}"
> +    '';
> +    phases = [ "installPhase" ];
> +    meta = with stdenvNoCC.lib; {

Maybe also add the homepage attribute to point to http://yann.lecun.com/exdb/mnist/index.html
