From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protobuf: 3.6 -> 3.7
Date: Fri, 05 Apr 2019 08:30:18 +0000
Message-ID: <57181.rc272489802@nixpkgs.nixlore.dev>
In-Reply-To: <57181.patch.905cdeecacec@nixpkgs.nixlore.dev>
References: <57181@nixpkgs.nixlore.dev> <57181.patch.905cdeecacec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57181#discussion_r272489802
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix
> @@ -18,15 +18,6 @@ buildPythonPackage rec {
>    nativeBuildInputs = [ google_apputils pyext ];
>    buildInputs = [ protobuf ];
>  
> -  patches = optional isPy37

We could use `optional (isPy37 && (versionOlder protobuf.version "3.7.0"))`.
