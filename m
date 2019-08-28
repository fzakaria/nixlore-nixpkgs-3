From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-cups-exporter: init at unstable-2019-03-17
Date: Wed, 28 Aug 2019 17:54:19 +0000
Message-ID: <67634.rc318714887@nixpkgs.nixlore.dev>
In-Reply-To: <67634.rc318683635@nixpkgs.nixlore.dev>
References: <67634@nixpkgs.nixlore.dev> <67634.rc318683635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67634#discussion_r318714887
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/cups-exporter.nix b/pkgs/servers/monitoring/prometheus/cups-exporter.nix
> @@ -0,0 +1,36 @@
> [...]
> +          --set PYTHONPATH "$PYTHONPATH" \
> +          --add-flags "$out/share/cups_exporter.py"
> +  '';
> +
> +  meta = with lib; {
> +    description = "A simple prometheus exporter for cups implemented in python";
> +    homepage = "https://github.com/ThoreKr/cups_exporter";
> +    license = licenses.free;

Oh damn, I forgot to change it to unfree. I actually opened an issue with upstream asking for one. So until it is done, unfree be it :)
