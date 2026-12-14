From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gradle: make Java use the IPv4 stack on darwin
Date: Mon, 14 Dec 2026 19:35:55 +0000
Message-ID: <602002.rc4919019925@nixpkgs.nixlore.dev>
In-Reply-To: <602002.rc4909998051@nixpkgs.nixlore.dev>
References: <602002@nixpkgs.nixlore.dev> <602002.rc4909998051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602002#discussion_r4919019925
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/java-hamcrest/package.nix b/pkgs/by-name/ja/java-hamcrest/package.nix
> @@ -32,6 +32,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  __darwinAllowLocalNetworking = true;

The normal Gradle daemon still needs to work with the loopback interface.
