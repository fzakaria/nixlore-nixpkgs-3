From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Theano cleanup
Date: Mon, 19 Jun 2017 23:02:08 +0000
Message-ID: <26580.c309597313@nixpkgs.nixlore.dev>
In-Reply-To: <26580@nixpkgs.nixlore.dev>
References: <26580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26580#issuecomment-309597313
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Cleaned up all the compiler stuff as per the prior discussion (used substituteInPlace as a cleaner substitution system without as many escaping issues as sed for this).
2. Locked nvcc to a Nix provided gcc as ran into issues with it using whatever one happens to be in the path as well (would be ideal if the nvcc package did this itself, but that seems outside the scope of the Theano work).
