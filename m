From: "Kaali" <Kaali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cocoa problems when trying to build gst-plugins-bad-1.12.3 on macOS / Darwin
Date: Fri, 23 Feb 2018 06:00:29 +0000
Message-ID: <35322.c367918289@nixpkgs.nixlore.dev>
In-Reply-To: <35322@nixpkgs.nixlore.dev>
References: <35322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35322#issuecomment-367918289
X-GitHub-Login: Kaali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gst-plugins-bad adds `-fobjc-arc` which probably means that it wants to use ARC. I guess disabling it would leak memory?

I probably could disable gst-plugins-bad, but I'm learning my way around Nix on macOS, and will probably want to build ARC enabled software later on. What is the difference that makes this a problem with Nix and not when building manually with XCode provided toolchain?
