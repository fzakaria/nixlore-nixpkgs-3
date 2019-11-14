From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yakyak init at 1.5.4-beta-rolling and (patched) electron-packager init at 14.0.6
Date: Thu, 14 Nov 2019 12:08:19 +0000
Message-ID: <69393.c553859660@nixpkgs.nixlore.dev>
In-Reply-To: <69393@nixpkgs.nixlore.dev>
References: <69393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69393#issuecomment-553859660
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For an easy merge of this, I'd suggest not using `node-packages-v10.{json,nix}` directly, but use the approach taken by e.g [remarkjs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/remarkjs/default.nix) where a distinct set of packages is used solely for the main package. `node-packages-v10.{json,nix}` are updated frequently and it's easier to maintain these sets separately on a per package basis for these NodeJS / Atom / Electron / Whatever based packages.

I know this is Nixpkgs' approach is inconsistent but it was [mentioned](https://github.com/NixOS/nixpkgs/pull/73087#issuecomment-553575334) before that this approach is better and as you can see, it's easier to maintain..
