From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgjwt: init at 0.0.1
Date: Sat, 11 Feb 2017 14:39:52 +0000
Message-ID: <22644.rc100668605@nixpkgs.nixlore.dev>
In-Reply-To: <22644.patch.7491a15ade1a@nixpkgs.nixlore.dev>
References: <22644@nixpkgs.nixlore.dev> <22644.patch.7491a15ade1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22644#discussion_r100668605
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/pgjwt/default.nix b/pkgs/servers/sql/postgresql/pgjwt/default.nix
> @@ -0,0 +1,24 @@
> +{stdenv, fetchgit}:
> +stdenv.mkDerivation rec {
> +  name="pgjwt-${version}";
> +  version="0.0.1";
> +  src = fetchgit {

Does this rely on submodules? If not, consider using a source archive, e.g., via `fetchFromGitHub`.
