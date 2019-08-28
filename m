From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ariang: init at 1.1.3
Date: Wed, 28 Aug 2019 17:29:27 +0000
Message-ID: <67616.rc318703731@nixpkgs.nixlore.dev>
In-Reply-To: <67616.patch.a295a5c85a72@nixpkgs.nixlore.dev>
References: <67616@nixpkgs.nixlore.dev> <67616.patch.a295a5c85a72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67616#discussion_r318703731
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/ariang/default.nix b/pkgs/servers/web-apps/ariang/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchurl, unzip }:
> +
> +stdenv.mkDerivation rec {
> +  name = "ariang-${version}";
> +  version = "1.1.3";
> +
> +  src = fetchurl {

```suggestion
  src = fetchFromGitHub {
    owner = "mayswind";
    repo = "AriaNg";
    rev = "AriaNg-${version}";
    sha256 = ...;
```
