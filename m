From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add setup-hook to fix darwin frameworks
Date: Thu, 16 Mar 2017 14:40:36 +0000
Message-ID: <22571.c287078180@nixpkgs.nixlore.dev>
In-Reply-To: <22571@nixpkgs.nixlore.dev>
References: <22571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22571#issuecomment-287078180
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pure CF doesn't really match the impure one featurewise. It will once https://github.com/apple/swift-corelibs-foundation/tree/master/CoreFoundation becomes the default and we can build it as part of our stdenv, but until then, a lot of the magic features in CF like toll-free bridging don't work on our pure one but lots of the standard Apple frameworks assume it.
