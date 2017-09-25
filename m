From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.buildImage` fails
Date: Mon, 25 Sep 2017 16:04:23 +0000
Message-ID: <29636.c331929555@nixpkgs.nixlore.dev>
In-Reply-To: <29636@nixpkgs.nixlore.dev>
References: <29636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29636#issuecomment-331929555
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, for anybody who has the same issue as me:  There is a way to make SSL certificates available inside of a sandbox builder.  Use something like `nix.sandboxPaths = [ "/etc/ssl/certs/ca-certificates.crt" ]` in your `configuration.nix` or `build-sandbox-paths = /etc/ssl/certs/ca-certificates.crt` in `nix.conf`.  You have to do this to make pulling from TLS secured resources work.
