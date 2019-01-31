From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Thu, 31 Jan 2019 02:50:10 +0000
Message-ID: <44047.c459194869@nixpkgs.nixlore.dev>
In-Reply-To: <44047@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#issuecomment-459194869
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The implementation basically bundles a QT_PLUGIN_PATH internally inside the built derivation, in nix-support, which the patched Qt knows to look for _first_.

That was my thought, too. #54525 addresses this the same way: paths registered at build-time are searched _first_, then we go through `PATH`.

> The easiest way to trigger the issue is with patch levels, assuming `MAJOR.minor.patch`, a mis-matched patch as in #47552 will cause breakage. The `qtCompatVersion` only handles `MAJOR.minor`.

So, Qt-upstream _claims_ that the `patch`-level versions are all ABI-compatible. I, uh, have found reason to mistrust them in the past. Particularly with "platform plugins", which is what causes the crashes. (Qt applications crash if they cannot load a platform plugin, but they usually handle other misversioned plugins correctly by *not loading them*.) I'm not going to merge anything until I'm satisfied that I can reproduce and fix #47552, but I think it will be enough not to put platform plugins into `propagatedUserEnvPkgs`.
