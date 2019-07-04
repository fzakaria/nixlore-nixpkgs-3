From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asciidoctor: include the asciidoctor-epub3 gem
Date: Thu, 04 Jul 2019 12:39:23 +0000
Message-ID: <64298.rc300380470@nixpkgs.nixlore.dev>
In-Reply-To: <64298.rc300379389@nixpkgs.nixlore.dev>
References: <64298@nixpkgs.nixlore.dev> <64298.rc300379389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64298#discussion_r300380470
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoctor/default.nix b/pkgs/tools/typesetting/asciidoctor/default.nix
> @@ -1,59 +1,29 @@
> [...]
> +  shell = mkShell { 
> +    buildInputs = 
> +      app.gems.mathematical.buildInputs ++ 
> +      app.gems.nokogiri.buildInputs ++ 
> +      [ bundix ]; 
>    };
> -}
> +in app.overrideAttrs (attrs: { passthru = attrs.passthru // { updateShell = shell; }; })

This doesn't work as `app.gems` isn't defined then.
