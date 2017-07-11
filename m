From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ring-daemon: init at 2017-07-11
Date: Tue, 11 Jul 2017 21:06:22 +0000
Message-ID: <27311.rc126807941@nixpkgs.nixlore.dev>
In-Reply-To: <27311.patch.484df87ab13f@nixpkgs.nixlore.dev>
References: <27311@nixpkgs.nixlore.dev> <27311.patch.484df87ab13f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27311#discussion_r126807941
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ring-daemon/default.nix b/pkgs/applications/networking/instant-messengers/ring-daemon/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +  src = fetchgit {
> +    url = https://gitlab.savoirfairelinux.com/ring/ring-daemon.git;
> +    rev = "006b8dc7be08fe9beb68709af71004e7bc1ceb5c";
> +    sha256 = "0ih9g0rismrhx6nqcy3jqfbcs166grg0shnfmrnmykl9h0xy8z47";
> +  };
> +
> +  buildInputs = [
> +    which

Tools that run only on the build host can be added to `nativeBuildInputs` (only really matters for cross compilation).
