From: "mstarzyk" <mstarzyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tab: init at 7.1
Date: Tue, 03 Sep 2019 20:49:39 +0000
Message-ID: <67965.rc320472055@nixpkgs.nixlore.dev>
In-Reply-To: <67965.rc320096149@nixpkgs.nixlore.dev>
References: <67965@nixpkgs.nixlore.dev> <67965.rc320096149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67965#discussion_r320472055
X-GitHub-Login: mstarzyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/tab/default.nix b/pkgs/tools/text/tab/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp tab $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Programming language/shell calculator";
> +    homepage    = https://tkatchev.bitbucket.io/tab/;

Why do you recommend quoting? Most examples at [Nixpkgs Contributors Guide](https://nixos.org/nixpkgs/manual/) are unquoted.
