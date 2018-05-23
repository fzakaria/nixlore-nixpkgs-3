From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] invoice2data: init at 0.2.93
Date: Wed, 23 May 2018 21:19:11 +0000
Message-ID: <40925.rc190402400@nixpkgs.nixlore.dev>
In-Reply-To: <40925.r122771094@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev> <40925.r122771094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925#discussion_r190402400
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/invoice2data/default.nix b/pkgs/development/python-modules/invoice2data/default.nix
> @@ -9,15 +9,17 @@ buildPythonPackage rec {
> [...]
>  
>    meta = with stdenv.lib; {
> -    description = "an e-mail encryption, virus- and spam- checking module, gateway and daemon";
> -    homepage = https://github.com/gpgmailencrypt/gpgmailencrypt;
> -    license = licenses.gpl3;
> +    description = "Data extractor for PDF invoices - invoice2data";
> +    homepage = https://github.com/invoice-x/invoice2data;
> +    license = licenses.mit;

I missed the meta block in my last review. Can you squash that into the first commit, so the remains of `gpgmailencrypt` are gone? (or squash everything together)
