From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docear: init at 1.2.0
Date: Mon, 27 May 2019 01:42:53 +0000
Message-ID: <61817.rc287626262@nixpkgs.nixlore.dev>
In-Reply-To: <61817.rc287621758@nixpkgs.nixlore.dev>
References: <61817@nixpkgs.nixlore.dev> <61817.rc287621758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61817#discussion_r287626262
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/docear/default.nix b/pkgs/applications/office/docear/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    echo "cd $out/share/" >> $out/bin/docear
> +    echo "${runtimeShell} docear.sh" >> $out/bin/docear
> +    chmod 0755 $out/bin/docear
> +    '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A unique solution to academic literature management";
> +    homepage = http://www.docear.org/;

Yes. Very new. Unquoted urls are going to eventually be deprecated. You don't *have* to quote it right now, but minimal effort now saves some time later when it has become deprecated.
