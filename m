From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: support multiple overrides
Date: Mon, 04 Dec 2017 19:44:29 +0000
Message-ID: <32318.c349082502@nixpkgs.nixlore.dev>
In-Reply-To: <32318@nixpkgs.nixlore.dev>
References: <32318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32318#issuecomment-349082502
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datakurre `buildPythonPackage` does some logic before it passes its results to `stdenv.mkDerivation`. When you use `overrideAttrs` or `overrideDerivation` that logic isn't re-executed when you do the overriding.
