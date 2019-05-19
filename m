From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub allows hash and content specified to diverge
Date: Sun, 19 May 2019 09:03:49 +0000
Message-ID: <61690.c493739641@nixpkgs.nixlore.dev>
In-Reply-To: <61690@nixpkgs.nixlore.dev>
References: <61690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61690#issuecomment-493739641
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's a feature, basically.  Let's not create yet another thread for discussing it.  You can join some of the existing ones.

TL;DR: fetchers are fixed-output derivations, i.e. content-addressable.  If you specify a hash that you have already (or can substitute etc.), nix won't attempt to build it.  One of original motivations is switching mirrors without rebuilds.
