From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.hpack: fix build
Date: Tue, 19 Mar 2019 20:42:35 +0000
Message-ID: <57808.rc267088242@nixpkgs.nixlore.dev>
In-Reply-To: <57808.rc266251980@nixpkgs.nixlore.dev>
References: <57808@nixpkgs.nixlore.dev> <57808.rc266251980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57808#discussion_r267088242
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hpack/default.nix b/pkgs/development/python-modules/hpack/default.nix
> @@ -15,7 +15,7 @@ buildPythonPackage rec {
>  
>    buildInputs = [ glibcLocales ];

Ahh, I see the pr title includes `python36Packages` so that's where the failure is.

Perhaps it should just be conditioned for that interpreter version.
