From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-sdk: kubeconfig: don't store absolute path to gcloud binary
Date: Thu, 13 Jun 2019 08:35:48 +0000
Message-ID: <63037.rc293264193@nixpkgs.nixlore.dev>
In-Reply-To: <63037.patch.6a166b2bfce2@nixpkgs.nixlore.dev>
References: <63037@nixpkgs.nixlore.dev> <63037.patch.6a166b2bfce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63037#discussion_r293264193
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
> @@ -68,7 +67,7 @@ in stdenv.mkDerivation rec {
>      disable_update_check = true" >> $out/google-cloud-sdk/properties
>  
>      # setup bash completion
> -    mkdir -p "$out/etc/bash_completion.d/"
> +    mkdir -p $out/etc/bash_completion.d/

that change isn't necessary
