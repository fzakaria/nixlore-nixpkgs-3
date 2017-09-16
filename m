From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd & ldc: Fix bootstrap dmd to build with sandboxing of nixUnstable and fix dmd to build on Darwin; Disable check phases of dmd and ldc because of sandboxing problem
Date: Sat, 16 Sep 2017 22:47:04 +0000
Message-ID: <29469.c329999392@nixpkgs.nixlore.dev>
In-Reply-To: <29469@nixpkgs.nixlore.dev>
References: <29469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29469#issuecomment-329999392
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was right in https://github.com/NixOS/nixpkgs/pull/29469#issuecomment-329968687 gethostbyaddr returns null.

I decided to just disable the check phase for now. Everything is building with sandboxing of Nix 1.12 including ldc.

I came to the conclusion that the check phase isn't the right place to test the packages because of the minimal environment given by the sandbox.
Is it really needed to restrict the network in sandboxing in such a way?
Wouldn't it make sense to shutdown sandboxing for the check phase?
In the meantime it seems to me, that it would make more sense to add tests to nixos/tests for those packages but I don't have any clue on how that is working.
