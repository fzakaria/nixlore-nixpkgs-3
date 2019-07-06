From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: init at 4.1.4
Date: Sat, 06 Jul 2019 14:30:55 +0000
Message-ID: <64166.rc300832955@nixpkgs.nixlore.dev>
In-Reply-To: <64166.patch.f0c32d1fecb9@nixpkgs.nixlore.dev>
References: <64166@nixpkgs.nixlore.dev> <64166.patch.f0c32d1fecb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64166#discussion_r300832955
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/suricata/default.nix b/pkgs/applications/networking/ids/suricata/default.nix
> @@ -0,0 +1,131 @@
> [...]
> +  postInstall = ''
> +    wrapProgram "$out/bin/suricatasc" \
> +      --prefix PYTHONPATH : $PYTHONPATH:$(toPythonPath "$out")
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A free and open source, mature, fast and robust network threat detection engine";
> +    homepage = https://suricata-ids.org;

Hint: We're probably going to deprecate unquoted URL syntax soon, if RFC 45 is merged.
