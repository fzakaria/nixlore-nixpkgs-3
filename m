From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropython: init at 1.12
Date: Wed, 04 Dec 2019 17:27:35 +0000
Message-ID: <74964.rc353881403@nixpkgs.nixlore.dev>
In-Reply-To: <74964.patch.9e633f5f5bb6@nixpkgs.nixlore.dev>
References: <74964@nixpkgs.nixlore.dev> <74964.patch.9e633f5f5bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74964#discussion_r353881403
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/micropython/default.nix b/pkgs/development/interpreters/micropython/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    repo   = "micropython";
> +    rev    = "v${version}";
> +    sha256 = "16pj6xpiai4y4g8fhn3b824zibgfv62l4ib091pj930q07g109bv";
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = with pkgs; [
> +    pkgconfig libffi python3 readline

pkgconfig belongs in `nativeBuildInputs`
