From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Sat, 21 Nov 2015 00:51:02 +0000
Message-ID: <11156.c158568457@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-158568457
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so this is a new example:

``` nix
buildImage { name = "python-link";
             run = ''
               mkdir bin
               ln -s ${python}/bin/${python.executable} bin/python
             '';
             config = { Cmd = [ "/bin/python" ]; }; }
```

The `run` script will be converted as derivation, its deps will be included (like for the config) and the contents of the run script will be inside the image. Just convenience.

Almost complete. I will probably add another convenience `runAsRoot`, which will run the script in a vm as root.
Accepting reviews before merging, like missing use cases ecc..
