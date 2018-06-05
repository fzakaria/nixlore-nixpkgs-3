From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prefix haskell package name with "haskell-"
Date: Tue, 05 Jun 2018 13:11:48 +0000
Message-ID: <41029.c394703290@nixpkgs.nixlore.dev>
In-Reply-To: <41029@nixpkgs.nixlore.dev>
References: <41029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41029#issuecomment-394703290
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the prefixing issue relating to Repology by using the first part of the attrpath (if the attrpath has a `.` in it) as a package "category", and making a rule that prefixes `haskell:` to the name of any nix package with the category `haskellPackages`. For example, https://repology.org/metapackage/haskell:mtl/versions . 

I think this issue should remain open because we haven't finished resolving the other potential issues regarding prefixing or not.
