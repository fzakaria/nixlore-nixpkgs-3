From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libguestfs: 1.38.6 -> 1.40.2
Date: Thu, 31 Oct 2019 20:40:40 +0000
Message-ID: <67572.rc341355785@nixpkgs.nixlore.dev>
In-Reply-To: <67572.patch.8e7327be161d@nixpkgs.nixlore.dev>
References: <67572@nixpkgs.nixlore.dev> <67572.patch.8e7327be161d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67572#discussion_r341355785
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libguestfs/default.nix b/pkgs/development/libraries/libguestfs/default.nix
> @@ -65,6 +65,8 @@ stdenv.mkDerivation rec {
>  
>    doInstallCheck = appliance != null;
>    installCheckPhase = ''
> +    runHook preInstallCheck

I don't think they are needless. Phases overrides ignoring pre and post hooks makes for bad examples. I'm not waiting for the situation when we'll need to add a pre build task on a batch of derivations for whatever reason and then realise half of them are just ignoring it. (it's an example).
So I believe it's good hygiene to start and end with pre and post hook whenever one resort to rewriting an entire phase.
