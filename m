From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed build python3.7-protobuf
Date: Fri, 14 Dec 2018 18:57:45 +0000
Message-ID: <52090.c447420879@nixpkgs.nixlore.dev>
In-Reply-To: <52090@nixpkgs.nixlore.dev>
References: <52090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52090#issuecomment-447420879
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package that's broken is `ola`. You will see in `pkgs/applications/misc/ola/default.nix` that the protobuf python package is overridden: https://github.com/NixOS/nixpkgs/blob/b366c1597d1ed38906b48049769dd8f871ef4053/pkgs/applications/misc/ola/default.nix#L20
It seems like OLA will support Protobuf 3.6 only after the next update: https://github.com/OpenLightingProject/ola/issues/1463
I've opened https://github.com/NixOS/nixpkgs/pull/52097 to address the issue.
