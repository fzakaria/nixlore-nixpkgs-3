From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/mailman: lots of big improvements
Date: Fri, 10 Jan 2020 17:28:13 +0000
Message-ID: <77444.rc365346014@nixpkgs.nixlore.dev>
In-Reply-To: <77444.rc365338166@nixpkgs.nixlore.dev>
References: <77444@nixpkgs.nixlore.dev> <77444.rc365338166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77444#discussion_r365346014
X-GitHub-Login: alyssais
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

Doesn’t do `leaveDotGit`.
