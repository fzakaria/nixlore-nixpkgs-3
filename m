From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow build is broken on master
Date: Tue, 05 Nov 2019 07:26:31 +0000
Message-ID: <71578.c549697207@nixpkgs.nixlore.dev>
In-Reply-To: <71578@nixpkgs.nixlore.dev>
References: <71578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71578#issuecomment-549697207
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an error in how the overlays directory gets folded over.... doing,
```
$ nix-shell -p "with import ./. { overlays = [ (import /home/jon/bazelOverlay.nix) ];}; python3Packages.tensorflow"
```
builds just fine.
