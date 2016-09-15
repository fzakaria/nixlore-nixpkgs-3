From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.linux.override { extraConfig = ... } stopped working?
Date: Thu, 15 Sep 2016 11:56:04 +0000
Message-ID: <17989.c247308098@nixpkgs.nixlore.dev>
In-Reply-To: <17989@nixpkgs.nixlore.dev>
References: <17989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17989#issuecomment-247308098
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A faster way to do that (doesn't need building the kernel):
`cat $(nix-build nixos -A config.system.build.kernel.configfile)`
