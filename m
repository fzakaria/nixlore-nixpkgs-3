From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up libpostal
Date: Tue, 10 Apr 2018 02:15:20 +0000
Message-ID: <38024.c379951751@nixpkgs.nixlore.dev>
In-Reply-To: <38024@nixpkgs.nixlore.dev>
References: <38024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38024#issuecomment-379951751
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of using their download script. It seems I should be able to acquire the data files directly.

```
let
  version = "v1.0.0";
  classifierData = fetchTarball "https://github.com/openvenues/libpostal/releases/download/${version}/language_classifier.tar.gz";
  libpostalData = fetchTarball "https://github.com/openvenues/libpostal/releases/download/${version}/libpostal_data.tar.gz";
  parserData = fetchTarball "https://github.com/openvenues/libpostal/releases/download/${version}/parser.tar.gz";
in
  ...
```

However these 3 paths are meant to be composed into a single path with directory structure similar to above. The `last_updated*` shouldn't be necessary. The above expression would fetch 3 into 3 store paths. What's the right way to do this?

Also I hope `fetchTarball` supports redirects. Or... https://github.com/NixOS/nix/issues/520

Or I just go with the fixed output derivation like fetchurl but write my own `build.sh` that does the above.
