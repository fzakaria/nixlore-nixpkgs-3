From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: icu4c installs correctly, but is broken on Darwin (can't find data files)
Date: Sun, 18 May 2014 18:21:26 +0000
Message-ID: <2687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2687
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ icuinfo
 <icuSystemParams type="icu4c">
    <param name="copyright"> Copyright (C) 2013, International Business Machines Corporation and others. All Rights Reserved. </param>
    <param name="product">icu4c</param>
    <param name="product.full">International Components for Unicode for C/C++</param>
    <param name="version">52.1</param>
    <param name="version.unicode">6.3</param>
    <param name="platform.number">3500</param>
    <param name="platform.type">Darwin</param>
    <param name="locale.default">en_US</param>
    <param name="locale.default.bcp47">en-US</param>
    <param name="converter.default">UTF-8</param>
    <param name="icudata.name">icudt52l</param>
    <param name="icudata.path"></param>
  <!-- n="cldr.version" ERROR: U_MISSING_RESOURCE_ERROR -->
  <!-- n="tz.version" ERROR: U_MISSING_RESOURCE_ERROR -->
    <param name="tz.default">America/Los_Angeles</param>
    <param name="cpu.bits">64</param>
    <param name="cpu.big_endian">0</param>
    <param name="os.wchar_width">4</param>
    <param name="os.charset_family">0</param>
    <param name="os.host">x86_64-apple-darwin10.2.0</param>
    <param name="build.build">x86_64-apple-darwin10.2.0</param>
    <param name="build.cc">gcc</param>
    <param name="build.cxx">g++</param>
    <param name="uconfig.internal_digitlist">1</param>
    <param name="uconfig.have_parseallinput">1</param>
    <param name="uconfig.format_fastpaths_49">1</param>
 </icuSystemParams>


ICU Initialization returned: U_FILE_ACCESS_ERROR
Plugin file is: /nix/store/a5z4ric7f3lrylnkv6hrhkx6c8dybb44-icu4c-52.1/lib/icu/icuplugins52.txt
```
`U_FILE_ACCESS_ERROR` also happens when I try to use the `text-icu` Haskell package.

I tried setting `ICU_DATA` to a number of things: `icu-config --icudata-install-dir`, `icu-config --icudatadir`, and `/usr/share/icu/`, where ICU data files are shipped with darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2687
