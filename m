From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin caffe
Date: Tue, 07 Aug 2018 17:14:27 +0000
Message-ID: <44616.rc208313290@nixpkgs.nixlore.dev>
In-Reply-To: <44616.rc208306791@nixpkgs.nixlore.dev>
References: <44616@nixpkgs.nixlore.dev> <44616.rc208306791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44616#discussion_r208313290
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/caffe/default.nix b/pkgs/applications/science/math/caffe/default.nix
> @@ -1,27 +1,50 @@
> [...]
> +
> +  test_model_weights = fetchurl {
> +    url = "http://dl.caffe.berkeleyvision.org/bvlc_reference_caffenet.caffemodel";
> +    sha256 = "472d4a06035497b180636d8a82667129960371375bd10fcb6df5c6c7631f25e0";
> +  };
> +
> +  # work around /usr/lib having different lib names than the framework
> +  macblas = runCommand "macblas" {

I think we want everyone to be using openblas though - not Apple's version.
