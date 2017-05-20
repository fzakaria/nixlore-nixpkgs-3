From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Passopolis password manager service
Date: Sat, 20 May 2017 06:31:39 +0000
Message-ID: <25907.rc117603334@nixpkgs.nixlore.dev>
In-Reply-To: <25907.patch.3f2c22ac8098@nixpkgs.nixlore.dev>
References: <25907@nixpkgs.nixlore.dev> <25907.patch.3f2c22ac8098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25907#discussion_r117603334
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/passopolis/default.nix b/pkgs/servers/passopolis/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +in antBuild {
> +  name = "passopolis-${version}";
> +
> +  src = fetchgit {
> +    url = "https://github.com/WeAreWizards/passopolis-server";
> +    sha256 = "0ywmymbjcfsxv1p1j0l0lw9cb7f79h23ic1c4b5w5nb0k9f4zvfq";
> +    rev = "${version}";
> +    leaveDotGit = true;

Will the build fail, if it cannot use git to obtain its commit? Leaving .git can lead to not-reproducible artifacts.
