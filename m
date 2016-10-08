From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron fails to build on OSX because assertion fails in libcap/default.nix
Date: Sat, 08 Oct 2016 00:47:55 +0000
Message-ID: <19308.c252391368@nixpkgs.nixlore.dev>
In-Reply-To: <19308@nixpkgs.nixlore.dev>
References: <19308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19308#issuecomment-252391368
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we'd all prefer to have everything be source based. That said, pull requests are usually accepted with binary blobs.

The main thing you're going to need to do is download the file, extract the .dmg, then copy it to $out/Applications/. You probably won't need to use something like patchelf because the binaries are probably not dynamically compiled. This means that the closure going to be bigger than it would be if we used Nix-pure stuff. makeWrapper doesn't work very well with mac bundles so it's probably not necessary.

Anyway, is there a reason you want to use Electron on Nix Mac? I usually just use homebrew for Application level stuff on my Mac computers.

https://github.com/NixOS/nixpkgs/issues/16455#issuecomment-228061221
