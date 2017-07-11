From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ring-daemon: init at 2017-07-11
Date: Tue, 11 Jul 2017 21:34:58 +0000
Message-ID: <27311.rc126814131@nixpkgs.nixlore.dev>
In-Reply-To: <27311.rc126807941@nixpkgs.nixlore.dev>
References: <27311@nixpkgs.nixlore.dev> <27311.rc126807941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27311#discussion_r126814131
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

A rule of thumb is that tools that are used only as part of the build process (hence only runs on the build machine) can/should be added to the native inputs. Consider the case where build and host machines differ (incompatible). In that case, a `which` built for the host would fail to run on the build machine, so if `which` was intended to be used during the build, you'd need to mark it as native. If `which` is intended to run on the host (suppose the program you're building shells out to `which` at runtime) you'd add it to `buildInputs`.
