From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keyfinder has no binaries
Date: Tue, 02 Feb 2021 09:39:53 +0000
Message-ID: <18475.c771504453@nixpkgs.nixlore.dev>
In-Reply-To: <18475@nixpkgs.nixlore.dev>
References: <18475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18475#issuecomment-771504453
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please revisit this. The binary is only thing installed from this package.
```
~ ❯ nix-shell -p keyfinder

[nix-shell:~]$ readlink -f $(which KeyFinder)
/nix/store/mdr1hj388zfxl3mqm84fmq8190mk024b-keyfinder-2.2/bin/KeyFinder

[nix-shell:~]$ tree -a /nix/store/mdr1hj388zfxl3mqm84fmq8190mk024b-keyfinder-2.2/
/nix/store/mdr1hj388zfxl3mqm84fmq8190mk024b-keyfinder-2.2/
└── bin
    └── KeyFinder

1 directory, 1 file
```
`KeyFinder` gave me a GUI with a dialog saying "A new version, 2.4, is available on...". 

EDIT:
![image](https://user-images.githubusercontent.com/852504/106582463-9e4eaf80-6509-11eb-8e09-40aea65f9b42.png)
