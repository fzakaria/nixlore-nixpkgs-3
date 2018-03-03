From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specify Version of Package in Build Inputs
Date: Sat, 03 Mar 2018 22:18:59 +0000
Message-ID: <36266.c370184402@nixpkgs.nixlore.dev>
In-Reply-To: <36266@nixpkgs.nixlore.dev>
References: <36266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36266#issuecomment-370184402
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it may seem paradoxical.  https://nixos.org/nixpkgs/manual/#sec-versioning

_Technically_ nix does make it easier to have multiple versions/configurations of packages in a single /nix/store, but the reality is that the multiplicity makes maintenance harder, so in NixPkgs we do _not_ maintain more versions/configurations unless there's some reason for the particular package.  (For example, we now have two openssl branches simultaneously.)

Still, you can probably make a _local_ copy of a package's expression and make it work as a different version.  It might be just changing two lines, it might be more work.  You may also find old expression versions in historical commits of NixPkgs...
