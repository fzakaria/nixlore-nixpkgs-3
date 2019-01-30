From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio regression OSX
Date: Wed, 30 Jan 2019 11:38:49 +0000
Message-ID: <54919.c458913502@nixpkgs.nixlore.dev>
In-Reply-To: <54919@nixpkgs.nixlore.dev>
References: <54919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54919#issuecomment-458913502
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have the ability to build on OSX at the moment but I have a hunch. Could you try this expression and see if that fixes things for you:
`nix-shell -p 'minio.overrideAttrs(_: { propagatedBuildInputs = [ darwin.libobjc darwin.apple_sdk.frameworks.IOKit ]; })'`

I'm not even sure `libobjc` is required or not, this is just copied from another expression so please also try: ``nix-shell -p 'minio.overrideAttrs(_: { propagatedBuildInputs = [ darwin.apple_sdk.frameworks.IOKit ]; })'`` and see if that works for you.
