From: "zzamboni" <zzamboni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vagrant: 1.9.5 -> 2.0.0
Date: Wed, 04 Oct 2017 15:01:47 +0000
Message-ID: <30017.c334185019@nixpkgs.nixlore.dev>
In-Reply-To: <30017@nixpkgs.nixlore.dev>
References: <30017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30017#issuecomment-334185019
X-GitHub-Login: zzamboni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I realized that if we just use the libraries and binaries included with Vagrant instead of replacing them with Nix's (i.e. comment out https://github.com/zzamboni/nixpkgs/blob/master/pkgs/development/tools/vagrant/default.nix#L69-L120), then all the errors go away. Is there a good reason not to do this? Since Vagrant is distributed with all the tools it needs, as long as they are contained within its own installation and used only by itself, why not leave them like this?
