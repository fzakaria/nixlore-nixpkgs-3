From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python27Packages.pillow doesn't include header files
Date: Tue, 30 May 2017 17:43:26 +0000
Message-ID: <25764.c304954380@nixpkgs.nixlore.dev>
In-Reply-To: <25764@nixpkgs.nixlore.dev>
References: <25764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25764#issuecomment-304954380
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, this kind of fell between the cracks.

I tried it, but it turns out I can't install pillow on Nix using pip:

```
$ nix-shell -p python27Packages.pip -p zlib
$ pip --user install pillow
Collecting pillow
  Using cached Pillow-4.1.1.tar.gz
Requirement already satisfied: olefile in ./.local/lib/python2.7/site-packages (from pillow)
Installing collected packages: pillow
  Running setup.py install for pillow ... error
[lots of logging elided]
    running build_ext

    The headers or library files could not be found for zlib,
    a required dependency when compiling Pillow from source.
```

I assume I'm holding it wrong, but I've never used pip before, and I thought that with `nix-shell -p zlib` the zlib headers would be available; `echo $buildInputs` shows the correct path.
