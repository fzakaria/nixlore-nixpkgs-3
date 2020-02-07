From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metals: 0.7.6 -> 0.8.1
Date: Fri, 07 Feb 2020 15:35:22 +0000
Message-ID: <79376.c583456265@nixpkgs.nixlore.dev>
In-Reply-To: <79376@nixpkgs.nixlore.dev>
References: <79376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79376#issuecomment-583456265
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @liff!

Metals 0.8 _supports_ Java 11, but it doesn't _require_ it, does it? I'm not very well versed in the conventions for this sort of thing with nixpkgs, but I wonder if it would make sense to keep the derivation the way that it was and let people choose which jdk they want to use. You could potentially change `all-packages.nix` to explicitly pass jdk11 in for both arguments, but it looks like currently it is using jdk8 as the default for most builds - I'm not sure whether there's a particular reason for that.

I'm hoping a more experienced Nix maintainer can weigh in on this.
