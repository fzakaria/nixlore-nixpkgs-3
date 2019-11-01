From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] update most packages I maintain
Date: Fri, 01 Nov 2019 23:47:56 +0000
Message-ID: <72020.rc341785081@nixpkgs.nixlore.dev>
In-Reply-To: <72020.patch.2e836933a0c3@nixpkgs.nixlore.dev>
References: <72020@nixpkgs.nixlore.dev> <72020.patch.2e836933a0c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72020#discussion_r341785081
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4318,6 +4318,7 @@ in {
>    kmsxx = (callPackage ../development/libraries/kmsxx {

so that certain hooks work correctly
```suggestion
  kmsxx = toPythonModule (callPackage ../development/libraries/kmsxx {
```
