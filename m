From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buku: 3.8 -> 4.1
Date: Tue, 29 Jan 2019 22:36:19 +0000
Message-ID: <54838.rc252047207@nixpkgs.nixlore.dev>
In-Reply-To: <54838.patch.ad7591c3ff8d@nixpkgs.nixlore.dev>
References: <54838@nixpkgs.nixlore.dev> <54838.patch.ad7591c3ff8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54838#discussion_r252047207
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/buku/default.nix b/pkgs/applications/misc/buku/default.nix
> @@ -1,14 +1,14 @@
>  { stdenv, python3, fetchFromGitHub, fetchpatch }:

To circumvent the dateparser problem:
```suggestion
{ stdenv, python36, fetchFromGitHub, fetchpatch }:
```
and add a comment with the reason.
This should be done in a separate commit referencing https://github.com/NixOS/nixpkgs/issues/52766 in the commit message so that it can easily be reverted.
