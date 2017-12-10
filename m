From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python: rewrite requiredPythonModules to prevent stack overflows
Date: Sun, 10 Dec 2017 19:30:53 +0000
Message-ID: <32544.rc155957456@nixpkgs.nixlore.dev>
In-Reply-To: <32544.rc155957209@nixpkgs.nixlore.dev>
References: <32544@nixpkgs.nixlore.dev> <32544.rc155957209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32544#discussion_r155957456
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -109,6 +107,7 @@ let
>          name = namePrefix + oldAttrs.name;

Right. That's because in this implementation `toPythonModule` is used directly inside `buildPythonPackage`. Let me remove the `name = namePrefix + oldAttrs.name;` line because its pretty useless anyway.
