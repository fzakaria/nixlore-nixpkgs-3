From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc service: BindToAddress and ListenAddress are different options, they should not be mistaken
Date: Mon, 17 Jul 2017 00:27:53 +0000
Message-ID: <27423.rc127621411@nixpkgs.nixlore.dev>
In-Reply-To: <27423.rc127617232@nixpkgs.nixlore.dev>
References: <27423@nixpkgs.nixlore.dev> <27423.rc127617232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27423#discussion_r127621411
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinc.nix b/nixos/modules/services/networking/tinc.nix
> @@ -131,7 +139,8 @@ in
>                Name = ${if data.name == null then "$HOST" else data.name}
>                DeviceType = ${data.interfaceType}
>                ${optionalString (data.ed25519PrivateKeyFile != null) "Ed25519PrivateKeyFile = ${data.ed25519PrivateKeyFile}"}
> -              ${optionalString (data.listenAddress != null) "BindToAddress = ${data.listenAddress}"}
> +              ${optionalString (data.listenAddress != null) "ListenAddress = ${data.listenAddress}"}
> +              ${optionalString (data.bindToAddress != null) "BindToAddress = ${data.bindToAddress}"}

IMHO mentioning this in the release notes should be enough.
