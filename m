From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quodlibet: fix tests
Date: Sat, 18 Jan 2020 00:35:43 +0000
Message-ID: <77796.rc368189093@nixpkgs.nixlore.dev>
In-Reply-To: <77796.patch.00a8de028e93@nixpkgs.nixlore.dev>
References: <77796@nixpkgs.nixlore.dev> <77796.patch.00a8de028e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77796#discussion_r368189093
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
> @@ -35,11 +35,11 @@ python3.pkgs.buildPythonApplication rec {

I would suggest to refactor it like this, both to make it cleaner and to be able to comment the ignores:

```suggestion
  pytestFlags = stdenv.lib.optionals (xineBackend || !withGstPlugins) [
    "--ignore=tests/plugin/test_replaygain.py"
  ] ++ [
    # upstream does actually not enforce source code linting
    "--ignore=tests/quality"
    # build failure on Arch Linux
    # https://github.com/NixOS/nixpkgs/pull/77796#issuecomment-575841355
    "--ignore=tests/test_operon.py"
  ];

```
