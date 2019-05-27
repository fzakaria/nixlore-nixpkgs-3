From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docear: init at 1.2.0
Date: Mon, 27 May 2019 01:40:58 +0000
Message-ID: <61817.rc287626086@nixpkgs.nixlore.dev>
In-Reply-To: <61817.rc287621758@nixpkgs.nixlore.dev>
References: <61817@nixpkgs.nixlore.dev> <61817.rc287621758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61817#discussion_r287626086
X-GitHub-Login: unode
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

Is this a new practice? Most URLs in nixpkgs are actually unquoted.
