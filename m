From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] masterpdfeditor: init at 4.2.70
Date: Wed, 01 Nov 2017 21:27:57 +0000
Message-ID: <27790.c341248404@nixpkgs.nixlore.dev>
In-Reply-To: <27790@nixpkgs.nixlore.dev>
References: <27790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27790#issuecomment-341248404
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As described by @ttuegel in [#30977](https://github.com/NixOS/nixpkgs/issues/30977#issuecomment-340955321), Qt applications currently don't seem to work when being run from `nix-shell` without a QT user environment in place, so that could have been my issue.

After having some dependent qt applications in my user environment, I was able to execute masterpdfeditor by `$(nix-build -A masterpdfeditor)/bin/masterpdfeditor4`, and also when adding it to my home environment (without the other qt application being pulled in).

I bumped to the latest version `4.3.61`, and added myself as maintainer. Also patched and added the `.desktop` file from there.

@CMCDragonkai could you give my [masterpdfeditor branch](https://github.com/flokli/nixpkgs/tree/masterpdfeditor) a try and if good push into this PR?
