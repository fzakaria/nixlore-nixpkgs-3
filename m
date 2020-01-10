From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/mailman: lots of big improvements
Date: Fri, 10 Jan 2020 17:09:20 +0000
Message-ID: <77444.rc365338166@nixpkgs.nixlore.dev>
In-Reply-To: <77444.patch.0b9835dc90b6@nixpkgs.nixlore.dev>
References: <77444@nixpkgs.nixlore.dev> <77444.patch.0b9835dc90b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77444#discussion_r365338166
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/web.nix b/pkgs/servers/mail/mailman/web.nix
> @@ -1,37 +1,38 @@
> [...]
> -
> -buildPythonPackage {
> -  name = "mailman-web-0";
> +buildPythonPackage rec {
> +  pname = "mailman-web-unstable";
> +  version = "2019-09-29";
> +
> +  src = fetchgit {

not sure if you already explored this, but there is a fetchFromGitLab helper. Generally they are less expensive because you just get an archive instead of an entire git history
