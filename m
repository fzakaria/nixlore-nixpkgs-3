From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: enable structuredAttrs by default
Date: Sun, 27 Dec 2026 07:27:20 +0000
Message-ID: <580477.rc5065077217@nixpkgs.nixlore.dev>
In-Reply-To: <580477.rc5062673187@nixpkgs.nixlore.dev>
References: <580477@nixpkgs.nixlore.dev> <580477.rc5062673187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580477#discussion_r5065077217
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227072720.QrcVmYnIkqoWdqDBdoMuEzHdwYlW93V6ZeWXbI4eYvw@z>

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -331,6 +333,7 @@ lib.extendMkDerivation {
>          '';
>  
>        strictDeps = true;
> +      inherit __structuredAttrs;

I wanted to do this in a follow up after this PR reaches master. Avoids the eval breakage in the automated master -> staging-next -> staging merges if someone adds it in the meantime.
