From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zplug: init at 2.4.2.
Date: Mon, 02 Sep 2019 11:40:20 +0000
Message-ID: <66508.rc319922315@nixpkgs.nixlore.dev>
In-Reply-To: <66508.patch.7cae4bd5b419@nixpkgs.nixlore.dev>
References: <66508@nixpkgs.nixlore.dev> <66508.patch.7cae4bd5b419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66508#discussion_r319922315
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zplug/default.nix b/pkgs/shells/zsh/zplug/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "zplug";
> +    repo = "zplug";
> +    rev = version;
> +    sha256 = "0hci1pbs3k5icwfyfw5pzcgigbh9vavprxxvakg1xm19n8zb61b3";
> +  };
> +
> +  phases = "installPhase";

Please avoid use of `phases` if possible. https://github.com/NixOS/nixpkgs/issues/28910
