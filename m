From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd: init at 0.5.0
Date: Fri, 26 Apr 2019 05:49:06 +0000
Message-ID: <60241.rc278814703@nixpkgs.nixlore.dev>
In-Reply-To: <60241.rc278808946@nixpkgs.nixlore.dev>
References: <60241@nixpkgs.nixlore.dev> <60241.rc278808946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60241#discussion_r278814703
X-GitHub-Login: JohnAZoidberg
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

Does it build for you now?

Yeah, I'm talking about `cargoSha256`.
I don't know what the reason could be, I'm building on NixOS.
I don't think there's a command to check the hash.

@Mic92 Do you know what `cargoSha256` depends on? Can we build the same Rust derivations on Linux and MacOS?
