From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CRAN packages have no description
Date: Mon, 20 Sep 2021 22:47:46 +0000
Message-ID: <76999.c923410040@nixpkgs.nixlore.dev>
In-Reply-To: <76999@nixpkgs.nixlore.dev>
References: <76999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76999#issuecomment-923410040
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package index that we use to generate the nix expressions unfortunately lack the title field for the packages. These are available in the package tarball (DESCRIPTION) so we could address this by unpacking the tarballs and pulling out the title. We already fetch the tarballs to compute a sha256 hash so this isn't difficult, though it would be an increase in resource requirements for updating.
