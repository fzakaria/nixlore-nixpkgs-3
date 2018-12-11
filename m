From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Debug symbols not available despite following manual
Date: Tue, 11 Dec 2018 20:30:33 +0000
Message-ID: <51872.c446350841@nixpkgs.nixlore.dev>
In-Reply-To: <51872@nixpkgs.nixlore.dev>
References: <51872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51872#issuecomment-446350841
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The separate debug files provided for qtscript are empty shells containing no actual debug symbols.
```
$  tree -as /nix/store/ix8vc9krrsajbfn2rcn118hgr2g0f9vw-qtscript-5.11.1-debug/lib/debug                          
/nix/store/ix8vc9krrsajbfn2rcn118hgr2g0f9vw-qtscript-5.11.1-debug/lib/debug
├── [       4096]  .build-id
│   ├── [       4096]  8c
│   │   └── [       2680]  f0d4a5c60e629b4c9b241539710e5e9e9bd1de.debug
│   └── [       4096]  f0
│       └── [       2680]  b975465eef50ed3be72bf9d6a697f44e8fc1d9.debug
├── [         57]  libQt5Script.so.5.11.1 -> .build-id/8c/f0d4a5c60e629b4c9b241539710e5e9e9bd1de.debug
└── [         57]  libQt5ScriptTools.so.5.11.1 -> .build-id/f0/b975465eef50ed3be72bf9d6a697f44e8fc1d9.debug
```
Probably qtScrip's build system already strips the libs aggressively before the fixupPhase saves the debug info in the separate output ?
