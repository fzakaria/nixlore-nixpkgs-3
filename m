From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot copy a file with mode 0444 in runInLinuxVM
Date: Thu, 06 Nov 2025 11:43:27 +0000
Message-ID: <46094.c3496786885@nixpkgs.nixlore.dev>
In-Reply-To: <46094@nixpkgs.nixlore.dev>
References: <46094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46094#issuecomment-3496786885
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce with
```nix
with import <nixpkgs> {};
pkgs.vmTools.runInLinuxVM (stdenv.mkDerivation rec {
  name = "asdf";
  kernel = pkgs.linuxKernel.kernels.linux_6_6; # used as an example of 0444 file
  buildInputs = [ kernel ];
  buildCommand = "cp $kernel/bzImage $out/"; #fails
})
```
If still an issue please comment
