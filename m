From: "Amar1729" <Amar1729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd: init at 0.5.0
Date: Fri, 26 Apr 2019 05:40:37 +0000
Message-ID: <60241.rc278813516@nixpkgs.nixlore.dev>
In-Reply-To: <60241.rc278808946@nixpkgs.nixlore.dev>
References: <60241@nixpkgs.nixlore.dev> <60241.rc278808946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60241#discussion_r278813516
X-GitHub-Login: Amar1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sd/default.nix b/pkgs/tools/text/sd/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner =  "chmln";
> +    repo =  pname;
> +    rev = version;
> +    sha256 =  "1y44qizciir75d1srwm1mlskhflab2b6153d19vblw410in82f5d";
> +  };
> +
> +  cargoSha256 = "1gls68lw8a2c3gsav70l2wasrgav68q5w1nf50jsrbqq9kb4i7nb";

is `0lg8lm4rv9ai61621l6pm19hnj7xzbiaj9v46ihfij1bw7ii54v4` kernel-specific or something? I'm currently building this on darwin, and changing either the `sha256` or the `cargoSha256` to `01g...` results in a sha mismatch and failed build.  
If this is supposed to be the cargoSha256, is there a way I can check this via command line (like with `nix-prefetch-github`)?
