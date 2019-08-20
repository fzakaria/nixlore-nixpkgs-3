From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sampler: init at 1.0.3
Date: Tue, 20 Aug 2019 12:15:14 +0000
Message-ID: <67036.rc315654714@nixpkgs.nixlore.dev>
In-Reply-To: <67036.patch.1104a9724efe@nixpkgs.nixlore.dev>
References: <67036@nixpkgs.nixlore.dev> <67036.patch.1104a9724efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67036#discussion_r315654714
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sampler/default.nix b/pkgs/applications/misc/sampler/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  modSha256 = "0wgwnn50lrg6ix5ll2jdwi421wgqgsv4y9xd5hfj81kya3dxcbw0";
> +
> +  subPackages = [ "." ];
> +
> +  buildInputs = [ alsaLib ];
> +
> +  meta = with stdenv.lib; {
> +    description = ''

`description` should preferably be single line and without an ending punctuation mark.
Use `longDescription` for multiline descriptions

https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
