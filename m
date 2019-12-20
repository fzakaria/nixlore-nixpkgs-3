From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Fri, 20 Dec 2019 03:07:20 +0000
Message-ID: <75827.rc360211597@nixpkgs.nixlore.dev>
In-Reply-To: <75827.rc359116187@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev> <75827.rc359116187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#discussion_r360211597
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -1,30 +1,33 @@
> [...]
>  # assert that everything needed for cuda is present and that the correct cuda versions are used
>  assert !cudaSupport || cudatoolkit != null;
>  assert cudnn == null || cudatoolkit != null;
>  assert !cudaSupport || (let majorIs = lib.versions.major cudatoolkit.version;
>                          in majorIs == "9" || majorIs == "10");
>  
> +# Using nix's protobuf instead of the bundled version with pytorch is considered broken.
> +assert useNixProtobuf == false;

Yeah... this was just hopeful code. I should have cleaned this up. Updating now.
