From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asciidoctor: include the asciidoctor-epub3 gem
Date: Thu, 04 Jul 2019 12:38:04 +0000
Message-ID: <64298.rc300379978@nixpkgs.nixlore.dev>
In-Reply-To: <64298.patch.f726160556e7@nixpkgs.nixlore.dev>
References: <64298@nixpkgs.nixlore.dev> <64298.patch.f726160556e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64298#discussion_r300379978
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoctor/default.nix b/pkgs/tools/typesetting/asciidoctor/default.nix
> @@ -1,59 +1,29 @@
> [...]
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ gpyh ];
> -    platforms = platforms.unix;
> +  shell = mkShell { 
> +    buildInputs = 
> +      app.gems.mathematical.buildInputs ++ 
> +      app.gems.nokogiri.buildInputs ++ 
> +      [ bundix ];

A more generic version would be:
```
inputsFrom = lib.attrValues app.gems;
buildInputs = [ bundix ];
```
