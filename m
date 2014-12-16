From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: allow adding extra modules through environment
Date: Tue, 16 Dec 2014 17:05:41 +0000
Message-ID: <5358.c67193649@nixpkgs.nixlore.dev>
In-Reply-To: <5358@nixpkgs.nixlore.dev>
References: <5358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5358#issuecomment-67193649
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman this is not true.

If I override (through pkgOverrides) certain libraries like ffmpeg, this impacts the kde tests. When I add patches to glibc, it impacts each and every system. When I change certain defaults regarding ssh logins, our ssh tests are affected. When I enable some service by default (like intrusion detection), it might have impact on many things that get hit by our test suite.

Basically, I use it to create my own flavour of nixos/nixpkgs (like an overlay). Of course I want to make sure that every test case nixos provides still works with the changes I introduce.
