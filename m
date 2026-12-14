From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gradle: make Java use the IPv4 stack on darwin
Date: Mon, 14 Dec 2026 08:18:44 +0000
Message-ID: <602002.rc4909998051@nixpkgs.nixlore.dev>
In-Reply-To: <602002.patch.5447d41cb140@nixpkgs.nixlore.dev>
References: <602002@nixpkgs.nixlore.dev> <602002.patch.5447d41cb140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602002#discussion_r4909998051
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214081844.nmtJ8xvAwouh46_hkVXBQXJMpWAv9y9VOhVEkhQ3RWg@z>

> diff --git a/pkgs/by-name/ja/java-hamcrest/package.nix b/pkgs/by-name/ja/java-hamcrest/package.nix
> @@ -32,6 +32,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  __darwinAllowLocalNetworking = true;

❓ why do we need this in addition to the setup hook code?
