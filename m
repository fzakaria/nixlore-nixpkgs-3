From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] truvari: init at 1.3.2
Date: Fri, 11 Oct 2019 03:31:02 +0000
Message-ID: <70877.rc333814065@nixpkgs.nixlore.dev>
In-Reply-To: <70877.patch.60bb288b402a@nixpkgs.nixlore.dev>
References: <70877@nixpkgs.nixlore.dev> <70877.patch.60bb288b402a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70877#discussion_r333814065
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/truvari/default.nix b/pkgs/applications/science/biology/truvari/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +      --replace "progressbar2==3.41.0" "progressbar2==3.42.0"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Structural variant comparison tool for VCFs";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ scalavision ];
> +    platforms = platforms.linux;

Remove this line: `meta.platforms` is set by `buildPythonApplication`.
