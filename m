From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add static output
Date: Fri, 15 Jun 2018 07:05:34 +0000
Message-ID: <41915.c397532954@nixpkgs.nixlore.dev>
In-Reply-To: <41915@nixpkgs.nixlore.dev>
References: <41915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41915#issuecomment-397532954
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `glibc.static`

Doesn't it require a compatible version of a dynamic glibc on the target system, as in https://tschottdorf.github.io/golang-static-linking-bug ? (But I suppose you could link with dynamic glibc yet static libxml2 and zlib.)

> The main objective is to be able to copy it and run it on a non "Nix system".

You may consider bundling your application with all dynamic dependencies, as in https://github.com/orivej/ldcp/ .
