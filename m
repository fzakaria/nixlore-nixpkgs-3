From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compilation: xxx-config binaries
Date: Thu, 29 Nov 2018 10:23:17 +0000
Message-ID: <51176.c442782225@nixpkgs.nixlore.dev>
In-Reply-To: <51176@nixpkgs.nixlore.dev>
References: <51176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51176#issuecomment-442782225
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You cannot use the cross-build version at buildtime. That's the point. And you cannot just replace `-config` binaries with pkg-config since they also contain application-specific data that we cannot replace. That's why I proposed a wrapper that takes `buildPackages.<package>` and replaces its own $out with the $out of the host library on stderr/stdout.
