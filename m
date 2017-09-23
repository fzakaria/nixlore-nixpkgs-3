From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl.sh: init at 2.9.5-1
Date: Sat, 23 Sep 2017 12:18:10 +0000
Message-ID: <29694.rc140632328@nixpkgs.nixlore.dev>
In-Reply-To: <29694.patch.02d9d40d99d5@nixpkgs.nixlore.dev>
References: <29694@nixpkgs.nixlore.dev> <29694.patch.02d9d40d99d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29694#discussion_r140632328
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/testssl/default.nix b/pkgs/applications/networking/testssl/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    sha256 = "0hz6g685jwl0c0jrdca746425xpwiwc8lnlc2gigga5hkcq8qzl9";
> +  };
> +
> +  buildInputs = with pkgs; [
> +    makeWrapper
> +  ];
> +
> +  # Replace /bin/pwd with the actual path to pwd in coreutils

Nit: this comment and those below just restate what the code immediately following obviously does, so seem redundant (similar to `int x = 1+1; /* add 1 to 1 */`).
