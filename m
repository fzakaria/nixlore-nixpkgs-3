From: "brixen" <brixen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a package for Rubinius.
Date: Tue, 09 Jul 2019 14:22:00 +0000
Message-ID: <64457.c509663102@nixpkgs.nixlore.dev>
In-Reply-To: <64457@nixpkgs.nixlore.dev>
References: <64457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64457#issuecomment-509663102
X-GitHub-Login: brixen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@manveru from your gist above, Rubinius built completely and installed the pre-installed gems, so that is great success! The build failed when trying to compile the VM (C++) tests, but there's no indication of why it failed.

If you want to test that part without rebuilding everything (does Nix blow away the build dir?), you can run `rake vm:test`, which will only rebuild Rubinius C++ components that need to be built and then compile the C++ tests.
