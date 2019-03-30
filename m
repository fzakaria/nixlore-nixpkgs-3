From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 doesn't build in Darwin sandbox
Date: Sat, 30 Mar 2019 10:40:10 +0000
Message-ID: <58557.c478233257@nixpkgs.nixlore.dev>
In-Reply-To: <58557@nixpkgs.nixlore.dev>
References: <58557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58557#issuecomment-478233257
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suspected, this derivation now fails on Hydra for Darwin, even though nothing in the derivation has changed that would cause it to fail:
https://github.com/NixOS/nixpkgs/pull/58557/checks?check_run_id=88804307

It fails with the same timeout issue as the attempts at upgrading Bazel to 0.23.x and 0.24.0.

cc @uri-canva @Profpatsch
