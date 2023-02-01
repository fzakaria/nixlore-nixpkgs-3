From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Darwin support for Swift
Date: Wed, 01 Feb 2023 20:04:27 +0000
Message-ID: <37473.c1412651313@nixpkgs.nixlore.dev>
In-Reply-To: <37473@nixpkgs.nixlore.dev>
References: <37473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37473#issuecomment-1412651313
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, CLI-based apps should definitely work. Some of the tools from the Swift toolchain itself are Swift CLI apps, like swiftpm and sourcekit-lsp, and they work fine.

We should be able to build Cocoa stuff too! I tested a very basic SwiftUI app, and we should also be able to move forward with the Swift components in mpv, for example.

There's a follow up PR (to master) that further upgrades to Swift 5.7.3, and fixes using Swift in a Nix shell (or other dev env): https://github.com/NixOS/nixpkgs/pull/213936

Beyond that, we just have to tackle issues as we go. For example, we did end up finding a compilation issue in the Perfect web framework (https://github.com/cachix/devenv/pull/312#issuecomment-1399328024). So far, that's the only one I know of.

But I think we're good to close this issue?
