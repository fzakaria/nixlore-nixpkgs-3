From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPythonPackage does not seem to be verifying the sha256 checksum
Date: Mon, 09 May 2016 12:31:15 +0000
Message-ID: <15311.c217851377@nixpkgs.nixlore.dev>
In-Reply-To: <15311@nixpkgs.nixlore.dev>
References: <15311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15311#issuecomment-217851377
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is standard (if unintuitive) nix behavior, if I'm understanding you correctly. `fetchurl` is a fixed-output derivation and really only cares about the output hash. It doesn't care where you got the content, as long as you have the correct hash (which makes intuitive sense, in a world with mirrors and spotty connectivity). When you copied the hash from another package, it looked to see if it already had that hash and just used it. For all it knows, you changing the URL was because that particular mirror was down.

One approach I've seen `fetchFromGitHub` take is to make the `basename` of the URL play a part in the final output hash, which makes confusing things like this go away, but costs us some flexibility.

Anyway, when copying around fixed-output derivation hashes, corrupt them a little (flip a non-zero digit to zero) before running a build.
