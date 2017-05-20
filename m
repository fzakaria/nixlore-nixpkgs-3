From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Passopolis password manager service
Date: Sat, 20 May 2017 14:05:16 +0000
Message-ID: <25907.rc117610215@nixpkgs.nixlore.dev>
In-Reply-To: <25907.rc117603334@nixpkgs.nixlore.dev>
References: <25907@nixpkgs.nixlore.dev> <25907.rc117603334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25907#discussion_r117610215
X-GitHub-Login: disassembler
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

It won't fail, but it will put garbage in the build.properties file. When running the ant jar command, it generates a build.properties file with the build time, git commit and description.
