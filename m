From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualboxExtpack: synchronize version with virtualbox
Date: Tue, 17 Mar 2020 11:33:15 +0000
Message-ID: <82774.c600022010@nixpkgs.nixlore.dev>
In-Reply-To: <82774@nixpkgs.nixlore.dev>
References: <82774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82774#issuecomment-600022010
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @B4dM4n Will the hash mismatch definitely be triggered here? (I know there is a big problem with hash mismatches not actually being caught because it is a fixed-output derivation.)

Yes, the output contains the version in its name and source:
```nix
fetchurl rec {
  name = "Oracle_VM_VirtualBox_Extension_Pack-${version}.vbox-extpack";
  url = "https://download.virtualbox.org/virtualbox/${version}/${name}";
...
```

The change of `version` will trigger a download of the new file, which will be checked against the old `sha256`.
