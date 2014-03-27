From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add zotero 4.0.19
Date: Thu, 27 Mar 2014 22:57:30 +0000
Message-ID: <2043.c38871402@nixpkgs.nixlore.dev>
In-Reply-To: <2043@nixpkgs.nixlore.dev>
References: <2043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2043#issuecomment-38871402
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are still both build-time and run-time dependencies. Inheriting them makes the build environment have those `xulrunner` and `bash` vars, and `substituteAll` function just picks them up. The references remain in the output script as before (run-time deps are determined by scanning for nix store hashes in the result).
