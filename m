From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoPatchelfHook: do not patch statically linked files
Date: Tue, 25 Sep 2018 01:47:58 +0000
Message-ID: <47222.c424180358@nixpkgs.nixlore.dev>
In-Reply-To: <47222@nixpkgs.nixlore.dev>
References: <47222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47222#issuecomment-424180358
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92: Status update: Something is still wrong here (I did the diffs with `nuke-refs` and removal of symlinks):

```
/nix/store/x5cm6sd3gdjmci52n8kvvjgswpfi4a70-cups-kyodialog3-8.1601 -> /nix/store/2gcjl6s908w2p1x89cf5j84kyh6rywgp-cups-kyodialog3-8.1601 has same content
/nix/store/37cysx7kadf9y20hxjlqv9q43mz5na75-elasticsearch-6.3.2 -> /nix/store/1cfq9hcl3hx9jf1bmdarmxvyq0z35v4g-elasticsearch-6.3.2 differs
/nix/store/1m2p230mapcdvlhf8krwk1akqk4ixn0n-franz-4.0.4 -> /nix/store/vndsx1f6cvayq1ycq6l95dn2xnxkh7zn-franz-4.0.4 differs
/nix/store/xrnz7ybyky0d4za6sv4bvr6wc44h1af2-gurobi-8.0.1 -> /nix/store/bjisljzafs9dkahsyrnnbp87hlb0cgqf-gurobi-8.0.1 has same content
/nix/store/cgyw3ypp23v52mnvy1dmy59dgbsxs75j-javacard-devkit-2.2.2 -> /nix/store/fadw4cch8s9fbc3g8q0nhw34djkwnl98-javacard-devkit-2.2.2 differs
/nix/store/nzwcjpyfhd79akibfx5crx8vzj61l0md-masterpdfeditor-5.1.12 -> /nix/store/gysbggmmkwqhxf7kvpfnii511dkfg11j-masterpdfeditor-5.1.12 has same content
/nix/store/kxg2vy5r5iv2cahi75791a03cb02dw7w-MaXX-Indy-1.1.0 -> /nix/store/ddnwh1spca4hrydy3h6ggncd8fhriigd-MaXX-Indy-1.1.0 differs
/nix/store/pjya5g02278sgnfkjnjadnfka8yqysdf-oracle-instantclient-12.2.0.1.0 -> /nix/store/l9lz6a8cnh7qrn8xfxzic40mhd671gr8-oracle-instantclient-12.2.0.1.0 differs
/nix/store/h9h3pnbp4r7wsfwyp4mp0pivl7xxcx8k-powershell-6.0.4 -> /nix/store/43riljrhgf9m9x32l47czc329x058fzp-powershell-6.0.4 differs
/nix/store/gsj66nn6k97vg0r1pk3s735v65fz08j4-reaper-5.94 -> /nix/store/yiyav307xry96a12ssm1w45gsdydnvka-reaper-5.94 differs
/nix/store/jslx0sp3c6fh6wav6v21856ybkv52lwq-teamviewer-13.1.3026 -> /nix/store/l4gdf66v1iwanzgrb988dxjnkkh0v7mz-teamviewer-13.1.3026 has same content
/nix/store/mqyz5nixjwibaqdg27bsr7wgnbk8kg8w-msodbcsql17-17.2.0.1-1 -> /nix/store/0fpca3zcl8r28gl40cv2kgwwz14nlqkp-msodbcsql17-17.2.0.1-1 differs
/nix/store/l0yfgzrjhyp9a5v29pxrhf9f47gm7x8q-virtlyst-1.2.0 -> /nix/store/yyvpdzbbh57xc2ksrj8cvahkmsd8l4la-virtlyst-1.2.0 differs
/nix/store/jv8hf696l8vzdfrav721cglsw63v9cf3-wavebox-3.14.10 -> /nix/store/vvmi7likxwdr149xijqc03hw99a87gb2-wavebox-3.14.10 differs
/nix/store/qfhf9f9irmd40ap6nzj40pqg37kb3msb-zoom-us-2.4.129780.0915 -> /nix/store/wwdq49h5qksw3ksmqpzqv8bb54ydi7lv-zoom-us-2.4.129780.0915 has same content
```

Some of these differences look a bit odd as well (might be `patchelf` versus non-`patchelf`ed):

```diff
   Version:                           1 (current)
   OS/ABI:                            UNIX - System V
   ABI Version:                       0
   Type:                              DYN (Shared object file)
   Machine:                           Advanced Micro Devices X86-64
   Version:                           0x1
   Entry point address:               0x44380
-  Start of program headers:          7983104 (bytes into file)
+  Start of program headers:          64 (bytes into file)
   Start of section headers:          7977872 (bytes into file)
   Flags:                             0x0
   Size of this header:               64 (bytes)
   Size of program headers:           56 (bytes)
-  Number of program headers:         8
+  Number of program headers:         7
   Size of section headers:           64 (bytes)
   Number of section headers:         31
-  Section header string table index: 28
+  Section header string table index: 30
```
