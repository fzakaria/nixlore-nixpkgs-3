From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.30 libraries link to glibc-2.27
Date: Wed, 01 Apr 2020 23:14:05 +0000
Message-ID: <84043.c607534770@nixpkgs.nixlore.dev>
In-Reply-To: <84043@nixpkgs.nixlore.dev>
References: <84043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84043#issuecomment-607534770
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible that this is related to the bootstrap-files? When I run `nix-build -A stdenv.bootstrapTools`, I get a lot of libraries linked to 2.27 in the store-path. Since our glibc is built with the stuff from the bootstrap-tools IIRC, a regeneration of all bootstrap-files would solve this, right?
