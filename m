From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acme.sh: add bind.dnsutils to PATH
Date: Mon, 06 Apr 2020 01:18:11 +0000
Message-ID: <84412.c609520204@nixpkgs.nixlore.dev>
In-Reply-To: <84412@nixpkgs.nixlore.dev>
References: <84412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84412#issuecomment-609520204
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! The reason CI is failing is because you need to add `bind` to the arguments at the top of the file so Nix can find what `bind.dnsutils` refers to, like so:

`{ stdenv, lib, fetchFromGitHub, makeWrapper, curl, openssl, socat, iproute, unixtools, bind }:`

However, there's a slightly simpler way: instead, add `dnsutils` to the arguments list, and then drop the `bind.` prefix. E.g.:

`{ stdenv, lib, fetchFromGitHub, makeWrapper, curl, openssl, socat, iproute, unixtools, dnsutils }:` and `lib.makeBinPath [ .... dnsutils ]`.
