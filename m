From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dnscrypt-proxy: 2.1.20 -> 2.1.22
Date: Mon, 21 Dec 2026 02:34:46 +0000
Message-ID: <593341.c7899721877@nixpkgs.nixlore.dev>
In-Reply-To: <593341@nixpkgs.nixlore.dev>
References: <593341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593341#issuecomment-7899721877
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is the test failure a sandbox artifact or a runtime problem?

This does appear to be a sandboxing issue related to dual-stack IPv4/v6 networking.

My understanding is that Hydra does not use sandboxing when building for Darwin, nor does `nix-darwin` on end-user systems as `nix.settings.sandbox` defaults to `false` on Darwin. So, it should be okay to leave this test running.
