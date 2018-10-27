From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalapack: switch to openblas and add test
Date: Sat, 27 Oct 2018 09:03:16 +0000
Message-ID: <49199.c433603938@nixpkgs.nixlore.dev>
In-Reply-To: <49199@nixpkgs.nixlore.dev>
References: <49199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49199#issuecomment-433603938
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@costrouc I had this in my initial version (see https://github.com/markuskowa/NixOS-QChem/blob/master/scalapack/default.nix). However, at least for now I decided against it for two reasons. (1) It requires some if-then-else statement to get the library string right, adding complexity to the derivation. (2) If I remember correctly MKL aready provides a version of ScaLAPACK. We probably want to use the MKL provided version instead.

If you decide to add MKL support to this derivation later, changing the names is no big effort.
