From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 0.13.0 -> 0.15.0
Date: Tue, 10 Jul 2018 12:24:49 +0000
Message-ID: <42735.c403803300@nixpkgs.nixlore.dev>
In-Reply-To: <42735@nixpkgs.nixlore.dev>
References: <42735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42735#issuecomment-403803300
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been using the 0.15 since the PR was submitted and it works fine for me (NixOS x86_64).

If the build succeeds that xmeans you don’t have the nix sandbox enabled and bazel was able to access the network from inside the build and download the missing package. Hydra/ofborg have sandboxing enabled to keep builds deterministic.
@jdanekrh if you set `sandbox = true` in your `/etc/nix/nix.conf` (`nix.useSandbox = true` in a NixOS config), you have the same behavior locally.
