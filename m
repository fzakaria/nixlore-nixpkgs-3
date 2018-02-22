From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cocoa problems when trying to build gst-plugins-bad-1.12.3 on macOS / Darwin
Date: Thu, 22 Feb 2018 17:38:03 +0000
Message-ID: <35322.c367760036@nixpkgs.nixlore.dev>
In-Reply-To: <35322@nixpkgs.nixlore.dev>
References: <35322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35322#issuecomment-367760036
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this!

Some things that can help:

- add ```-fno-objc-arc```  to NIX_COMPILE_CFLAGS/NIX_LDFLAGS
- try applying patches and configureFlags from [MacPorts](https://github.com/macports/macports-ports/blob/master/gnome/gstreamer1-gst-plugins-bad/Portfile) and [Homebrew](https://github.com/Homebrew/homebrew-core/blob/master/Formula/gst-plugins-bad.rb)
- try setting NIX_DEBUG=true in the environment to get what the actual Clang call is (there's probably a flag there that shouldn't be there)

Also gst-plugins-bad might not actually be needed by mopidy. You could try temporarily disabling it to see how mopidy deals with it (we sometimes disable dependencies only on Darwin with ```++ stdenv.lib.optional stdenv.isDarwin gst-plugins-bad``` in buildInputs).
