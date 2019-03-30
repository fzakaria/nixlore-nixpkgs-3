From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cracklib: 2.9.6 -> 2.9.7, generate dictionary from wordlists
Date: Sat, 30 Mar 2019 20:09:40 +0000
Message-ID: <56805.c478285533@nixpkgs.nixlore.dev>
In-Reply-To: <56805@nixpkgs.nixlore.dev>
References: <56805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56805#issuecomment-478285533
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning Looks like we needed a [`share/cracklib/pw_dict.pwd.gz`](https://gist.github.com/worldofpeace/0b391db8304c34eb2198e09752f8e474)?

Output of this build is
```
result
├── bin
│   ├── cracklib-check
│   ├── cracklib-format
│   ├── cracklib-packer
│   ├── cracklib-unpacker
│   └── create-cracklib-dict
├── include
│   ├── crack.h
│   └── packer.h
├── lib
│   ├── libcrack.la
│   ├── libcrack.so -> libcrack.so.2.9.0
│   ├── libcrack.so.2 -> libcrack.so.2.9.0
│   └── libcrack.so.2.9.0
├── sbin -> bin
└── share
    ├── cracklib
    │   ├── cracklib.magic
    │   ├── cracklib-small
    │   ├── pw_dict.hwm
    │   ├── pw_dict.pwd
    │   └── pw_dict.pwi
...(locales excluded)
```
