From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] invoice2data: init at 0.2.93
Date: Sun, 27 May 2018 18:12:12 +0000
Message-ID: <40925.rc191084148@nixpkgs.nixlore.dev>
In-Reply-To: <40925.r123591433@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev> <40925.r123591433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925#discussion_r191084148
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/invoice2data/default.nix b/pkgs/development/python-modules/invoice2data/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  # pdfminer is an optional way to parse PDF files, but it has some issues. pdfminer.six will needed to be packaged though
> +  propagatedBuildInputs = [ unidecode dateparser pyyaml pillow chardet ];
> +
> +  # Tests fails even when ran manually on my ubuntu machine !!
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Data extractor for PDF invoices - invoice2data";

Remove ` - invoice2data`
