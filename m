From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: split off perl-dependent components of groff?
Date: Tue, 27 Jun 2017 14:17:43 +0000
Message-ID: <26892.c311372393@nixpkgs.nixlore.dev>
In-Reply-To: <26892@nixpkgs.nixlore.dev>
References: <26892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26892#issuecomment-311372393
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `buildInputs` are global for the entire derivation. Nix will automatically discover (via hash scanning) which outputs depend on which paths. So you should ensure that the `out` output has no references to Perl.

The description for `nativeBuildInputs` is perhaps misleading. The "should not" is a requirement on the package author. If you store the path of a native build input in the output, then it will be part of the closure. 

Also, I think Perl should be a `buildInput` in this case.
