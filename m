From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: result symlink stops buildPythonPackage
Date: Sun, 20 Mar 2016 22:16:13 +0000
Message-ID: <14043.c199046582@nixpkgs.nixlore.dev>
In-Reply-To: <14043@nixpkgs.nixlore.dev>
References: <14043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14043#issuecomment-199046582
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

It's because the target of the `result` symlink is in the nix store (`/nix/store/1qr1slnjq3i4cd2lmmrh1n4ygqc7m2m1-python3.5-sampleproject-1.2.0`) and owned by root user. My nix build is running as `nixbld1`, so can't touch it.

I also have other symlinks to read-only locations which would also cause problems, even if `result` were removed.
