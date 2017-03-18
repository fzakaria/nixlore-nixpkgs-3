From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-4: small improvements on Darwin and elsewhere
Date: Sat, 18 Mar 2017 19:25:41 +0000
Message-ID: <24014.c287568714@nixpkgs.nixlore.dev>
In-Reply-To: <24014@nixpkgs.nixlore.dev>
References: <24014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24014#issuecomment-287568714
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not runtime dependency (as discussed on IRC), but perhaps the supporting python bits for scan-view should be moved as well?

```
$ git rev-parse HEAD
4707ac31f1a8406aaa6b8d892512fe59388349a5
$ nix-build -A clang_4.cc
/nix/store/m0wld6jq7xw2cnchrxijyri0xw44svpq-clang-4.0.0
$ ls -l result
lrwxrwxrwx 1 will users 55 Mar 18 14:19 result -> /nix/store/m0wld6jq7xw2cnchrxijyri0xw44svpq-clang-4.0.0
$ tree -ah ./result/share
./result/share
├── [4.0K]  clang
│   ├── [1.4K]  clang-format-bbedit.applescript
│   ├── [7.0K]  clang-format.el
│   ├── [ 17K]  clang-include-fixer.el
│   └── [3.1K]  clang-rename.el
├── [4.0K]  man
│   └── [4.0K]  man1
│       └── [3.7K]  scan-build.1.gz
├── [4.0K]  scan-build
│   ├── [1.3K]  scanview.css
│   └── [ 16K]  sorttable.js
└── [4.0K]  scan-view
    ├── [ 318]  bugcatcher.ico
    ├── [ 18K]  FileRadar.scpt
    ├── [   0]  GetRadarVersion.scpt
    ├── [8.0K]  Reporter.py
    ├── [ 25K]  ScanView.py
    └── [5.9K]  startfile.py

5 directories, 13 files
```
