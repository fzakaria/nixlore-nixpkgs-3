From: "raymondhoagland" <raymondhoagland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BundlerEnv UTF-8 encoding
Date: Sat, 16 Sep 2017 06:46:28 +0000
Message-ID: <29385.c329950303@nixpkgs.nixlore.dev>
In-Reply-To: <29385@nixpkgs.nixlore.dev>
References: <29385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29385#issuecomment-329950303
X-GitHub-Login: raymondhoagland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing glibcLocales seems to allow me to properly set the encoding with
```bash
export LC_ALL="en_US.utf-8"
export LANG="en_US.utf-8"
```
at various points, but none of which have any real impact.  Adding a custom gemConfig doesn't help because it's not the actual build of the gem that is having issues, and the postBuild action is applied after stubbing so it's already failed.

The best workaround I've been able to come up with so far is to circumvent bundlerEnv by using buildRubyGem and maintaining a secondary gemset.nix file that only has `xcode-install` and its dependencies.  If there's a better way to do this I'd still like to know because this seems like bad practice.
