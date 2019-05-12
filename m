From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pfstools: add netpbm support (fix #60841)
Date: Sun, 12 May 2019 16:51:54 +0000
Message-ID: <61083.c491611288@nixpkgs.nixlore.dev>
In-Reply-To: <61083@nixpkgs.nixlore.dev>
References: <61083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61083#issuecomment-491611288
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds for me, non-nixos linux x86_64.

Again, works under macos 10.13 with the changes mentioned in the other thread https://github.com/NixOS/nixpkgs/pull/61050#issuecomment-491549576, but you'll _also_ have to change the references to `"*.so*"` in this PR to `"*.${stdenv.hostPlatform.extensions.sharedLibrary}*"`.
