From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlyoom service: init
Date: Fri, 24 Feb 2017 07:10:31 +0000
Message-ID: <23135.rc102889450@nixpkgs.nixlore.dev>
In-Reply-To: <23135@nixpkgs.nixlore.dev>
References: <23135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23135#discussion_r102889450
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/earlyoom/default.nix b/pkgs/os-specific/linux/earlyoom/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation {
> +  name = "earlyoom";

Name should include the version. Like this:

```
stdenv.mkDerivation rec {
  name = "earlyoom-${version}";
  version = ...
...
```
