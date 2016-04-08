From: "larkery" <larkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Accessible documentation
Date: Fri, 08 Apr 2016 14:15:54 +0000
Message-ID: <11499.c207447851@nixpkgs.nixlore.dev>
In-Reply-To: <11499@nixpkgs.nixlore.dev>
References: <11499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11499#issuecomment-207447851
X-GitHub-Login: larkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So for future reference, 

```
       postBuild = ''
       for infofile in "$out/share/info/"*.info*; do
          ${pkgs.texinfo}/bin/install-info "$infofile" "$out/share/info/dir2"
       done
       '';
```

works, but generating the texinfo index into `$out/share/info/dir` does not because the more fundamental `nix-env` script  `corepkgs/buildenv.pl` will not link anything whose path ends with `info/dir/`
