From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ps2client: init at 2018-10-18
Date: Sun, 16 Dec 2018 19:06:08 +0000
Message-ID: <52396.rc241992087@nixpkgs.nixlore.dev>
In-Reply-To: <52396.patch.dd6742bece98@nixpkgs.nixlore.dev>
References: <52396@nixpkgs.nixlore.dev> <52396.patch.dd6742bece98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52396#discussion_r241992087
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ps2client/default.nix b/pkgs/applications/networking/ps2client/default.nix
> @@ -0,0 +1,25 @@
> +{ fetchFromGitHub, stdenv }:

Normally, stdenv is the first derivation and the fetch function the second, followed by the other parameters.

```suggestion
{ stdenv, fetchFromGitHub }:
```
