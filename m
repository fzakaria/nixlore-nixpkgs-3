From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-sdk: kubeconfig: don't store absolute path to gcloud binary
Date: Fri, 14 Jun 2019 21:39:56 +0000
Message-ID: <63037.rc294002994@nixpkgs.nixlore.dev>
In-Reply-To: <63037.rc293264193@nixpkgs.nixlore.dev>
References: <63037@nixpkgs.nixlore.dev> <63037.rc293264193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63037#discussion_r294002994
X-GitHub-Login: flokli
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

yeah, that was just to remove the superfluous double quotes and match style with the rest - we don't have spaces in `$out` etc.

In fact, I should change the line below that one too :-)
