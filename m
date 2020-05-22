From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nottetris2: init at 2.0
Date: Fri, 22 May 2020 11:49:49 +0000
Message-ID: <87028.rc429201266@nixpkgs.nixlore.dev>
In-Reply-To: <87028.patch.29d026699b33@nixpkgs.nixlore.dev>
References: <87028@nixpkgs.nixlore.dev> <87028.patch.29d026699b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87028#discussion_r429201266
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nottetris2/default.nix b/pkgs/games/nottetris2/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +in
> +
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "Stabyourself";
> +    repo = pname;

Would it be possible to `fetchurl` from https://stabyourself.net/nottetris2/ instead? The website appears to be by far more reachable on the internet than the github when searching for `nottetris2`, and I can't find a link from the website to the github — the github being identity theft, while unlikely, is unfortunately always a possibility. This being said, I notice that `orthorobot` already uses the github, so… it's probably not that bad to add one dependency on this github here, but I wonder where the “authority” was taken from when merging `orthorobot` :)
