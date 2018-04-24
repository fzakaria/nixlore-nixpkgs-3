From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clementine fails to build after chromaprint update
Date: Tue, 24 Apr 2018 10:19:59 +0000
Message-ID: <39179.c383881096@nixpkgs.nixlore.dev>
In-Reply-To: <39179@nixpkgs.nixlore.dev>
References: <39179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39179#issuecomment-383881096
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should've actually been fixed by #38513.
This broke `clementine`, so I decided to revert the commit as it actively broke parts of our package set. When running `nix-build -A clementine` from `nixpkgs` master (65abd2e63f1 ATM) the built `clementine` will be fetched from the binary cache.
