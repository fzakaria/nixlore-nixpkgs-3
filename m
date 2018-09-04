From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build fails with Broken pipe with SSH substitutor because nix-daemon.service lacks ssh in PATH
Date: Tue, 04 Sep 2018 12:20:05 +0000
Message-ID: <46038.c418346281@nixpkgs.nixlore.dev>
In-Reply-To: <46038@nixpkgs.nixlore.dev>
References: <46038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46038#issuecomment-418346281
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the issue was introduced in https://github.com/NixOS/nixpkgs/commit/de02b5e53bd94b7f433ef7547c28fd68f0e19fa2#diff-fa3c1b3dd281ef722c173d8c5d801d7fL379

and before there was

```
      { path = [ nix pkgs.openssl.bin pkgs.utillinux config.programs.ssh.package ]
          ++ optionals cfg.distributedBuilds [ pkgs.gzip ]; 
```

CC @edolstra @obadz
