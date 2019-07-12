From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sngrep: init at 1.4.6
Date: Fri, 12 Jul 2019 00:15:33 +0000
Message-ID: <62769.rc302788012@nixpkgs.nixlore.dev>
In-Reply-To: <62769.patch.4d75d04d52d1@nixpkgs.nixlore.dev>
References: <62769@nixpkgs.nixlore.dev> <62769.patch.4d75d04d52d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62769#discussion_r302788012
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/sngrep/default.nix b/pkgs/applications/networking/sniffers/sngrep/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "irontec";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0fj13pim5bfm3a2nr05apspraf29klpmcnhmycklfmrlncq5xqdf";
> +  };
> +
> +  buildInputs = [
> +    autoconf automake libpcap ncurses pcre openssl ncurses

You should move `autoconf` and `automake` to `nativeBuildInputs`.
