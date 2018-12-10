From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-cli: init at 1.6.0
Date: Mon, 10 Dec 2018 12:36:42 +0000
Message-ID: <51637.rc240193443@nixpkgs.nixlore.dev>
In-Reply-To: <51637.rc239762551@nixpkgs.nixlore.dev>
References: <51637@nixpkgs.nixlore.dev> <51637.rc239762551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51637#discussion_r240193443
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden-cli/default.nix b/pkgs/tools/security/bitwarden-cli/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  buildInputs = [ nodejs ];
> +  buildCommand = ''
> +    unpackPhase  
> +    cd "$sourceRoot"
> +    export HOME="."
> +
> +    npm install

Yes. You’ll need to use Nixpkgs’s node infrastructure to pull in the dependencies purely. Have a look at other node packages to get an idea of how to do this. The manual should help too.
