From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-7.0.4-binary build failure: ghc-cabal unsupported operation
Date: Mon, 04 Feb 2013 19:21:11 +0000
Message-ID: <286.c13094016@nixpkgs.nixlore.dev>
In-Reply-To: <286@nixpkgs.nixlore.dev>
References: <286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286#issuecomment-13094016
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One option (based on the thread @edolstra linked) would be to add a package for linux kernel headers from your version and set the kernelHeaders in nixpkgs to that. It will require rebuilding everything, but it will guarantee that your packages don't use syscalls they don't have.
