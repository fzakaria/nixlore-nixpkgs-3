From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically link OS X applications to ~/Applications
Date: Thu, 30 Jun 2016 21:33:59 +0000
Message-ID: <16455.c229795592@nixpkgs.nixlore.dev>
In-Reply-To: <16455@nixpkgs.nixlore.dev>
References: <16455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16455#issuecomment-229795592
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eventually, I think we'll want to have some sort of "macOS app wrapper" functionality. This would create a fake .app file, requiring an exe path, some resources, and some .plist metadata. That's all ".app" bundles are really and I don't think they care if it's actually a symlink skeleton and not the real files. This would be especially useful for apps that  need to access special Mac APIs that aren't provided to non-apps.
