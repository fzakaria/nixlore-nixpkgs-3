From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: add patch to use utf-8 when LANG is unset
Date: Thu, 09 May 2019 20:19:46 +0000
Message-ID: <61202.c491051094@nixpkgs.nixlore.dev>
In-Reply-To: <61202@nixpkgs.nixlore.dev>
References: <61202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61202#issuecomment-491051094
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some possible things that may work:

- we can use PATH_LOCALE to put custom locales in the stdenv
- create a C.UTF-8, using the same method done in https://reviews.freebsd.org/D17833
- just set LC_CTYPE=UTF-8 everywhere on macOS
