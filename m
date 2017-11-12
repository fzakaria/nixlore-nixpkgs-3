From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdupes: init at 1.8
Date: Sun, 12 Nov 2017 19:40:30 +0000
Message-ID: <26920.c343761540@nixpkgs.nixlore.dev>
In-Reply-To: <26920@nixpkgs.nixlore.dev>
References: <26920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26920#issuecomment-343761540
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! You missed @bennofs workaround to avoid src hash being different on Darwin (testdir subdirectories contains unicode characters in their names) :

```nix
  src = fetchFromGitHub {
    owner = "jbruchon";
    repo  = "jdupes";
    rev   = "v${version}";
    sha256 = "0nswqylzgpgqgcfgl99dkrcs05zxpzj5dcla2ib9mywl4xavszax";
    postFetch = "$unpackCmd $downloadedFile && rm -r ${name}/testdir";
  };
```

Also BTRFS support should be enabled on Linux platforms only :
```nix
  makeFlags = [ "PREFIX=$(out)" ] ++ stdenv.lib.optional stdenv.isLinux "ENABLE_BTRFS=1";
```
