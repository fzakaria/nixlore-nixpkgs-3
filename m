From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Wed, 06 Dec 2017 01:05:05 +0000
Message-ID: <24986.rc155122577@nixpkgs.nixlore.dev>
In-Reply-To: <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r155122577
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,157 @@
> [...]
> +}:
> +
> +let
> +  customHunspell = hunspellWithDicts [hunspellDicts.en-us];
> +in python3.pkgs.buildPythonApplication rec {
> +  name = "onboard-${version}";
> +  majorVersion = "1.4";
> +  version = "${majorVersion}.1";

It is preferred to move the helper definitions (like version) to the `let` statement in order not to pollute the build environment.
