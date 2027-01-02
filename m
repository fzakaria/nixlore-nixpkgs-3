From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: inherit lib functions into global scope
Date: Sat, 02 Jan 2027 03:03:58 +0000
Message-ID: <519141.rc5120333792@nixpkgs.nixlore.dev>
In-Reply-To: <519141.rc5120126048@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev> <519141.rc5120126048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141#discussion_r5120333792
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix

I've done a bad job at being consistent with this. I typically try to inherit everything _except_ these, because they're always going to be used once, and we can avoid adding them to the global symbols. But we could also include them if you prefer it stylistically.
