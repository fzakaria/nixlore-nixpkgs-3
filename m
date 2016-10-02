From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notepadqq: init at 0.53.0
Date: Sun, 02 Oct 2016 12:45:25 +0000
Message-ID: <19161.rc81469552@nixpkgs.nixlore.dev>
In-Reply-To: <19161.patch.bfe3f70fc8ea@nixpkgs.nixlore.dev>
References: <19161@nixpkgs.nixlore.dev> <19161.patch.bfe3f70fc8ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19161#discussion_r81469552
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/notepadqq/default.nix b/pkgs/applications/editors/notepadqq/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      repo = "codemirror";
> +      rev = "d790fc39c1a5f06aa66415110b8ebe3026df665a";
> +      sha256 = "1xni27gd8fzq0pcdy531hbgr8vazign782dgdy8jm5d3awlsp14a";
> +    };
> +  };
> +in stdenv.mkDerivation {
> +  name = "notepadqq-${version}";
> +  src = sources.src;

Equivalently, `inherit (sources) src`
