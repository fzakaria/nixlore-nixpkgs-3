From: "nlvw" <nlvw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-cli: init at 1.6.0
Date: Fri, 07 Dec 2018 17:30:46 +0000
Message-ID: <51637.rc239886102@nixpkgs.nixlore.dev>
In-Reply-To: <51637.rc239762551@nixpkgs.nixlore.dev>
References: <51637@nixpkgs.nixlore.dev> <51637.rc239762551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51637#discussion_r239886102
X-GitHub-Login: nlvw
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

npm is used to bring in node dependencies (npm install).  The wiki states that sandbox mode removes internet access, so this will not work.

Will this prevent this package being able to merge?
