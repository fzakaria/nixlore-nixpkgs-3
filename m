From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: icu4c installs correctly, but is broken on Darwin (can't find data files)
Date: Sun, 18 May 2014 19:15:39 +0000
Message-ID: <2687.c43448613@nixpkgs.nixlore.dev>
In-Reply-To: <2687@nixpkgs.nixlore.dev>
References: <2687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2687#issuecomment-43448613
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current master looks good on `x86_64-linux`:
```
$ ./result/bin/icuinfo 
 <icuSystemParams type="icu4c">
    <param name="copyright"> Copyright (C) 2013, International Business Machines Corporation and others. All Rights Reserved. </param>
    <param name="product">icu4c</param>
    <param name="product.full">International Components for Unicode for C/C++</param>
    <param name="version">52.1</param>
    <param name="version.unicode">6.3</param>
    <param name="platform.number">4000</param>
    <param name="platform.type">Linux</param>
    <param name="locale.default">en_US</param>
    <param name="locale.default.bcp47">en-US</param>
    <param name="converter.default">UTF-8</param>
    <param name="icudata.name">icudt52l</param>
    <param name="icudata.path"></param>
    <param name="cldr.version">24.0</param>
    <param name="tz.version">2013g</param>
    <param name="tz.default">CET</param>
    <param name="cpu.bits">64</param>
    <param name="cpu.big_endian">0</param>
    <param name="os.wchar_width">4</param>
    <param name="os.charset_family">0</param>
    <param name="os.host">x86_64-unknown-linux-gnu</param>
    <param name="build.build">x86_64-unknown-linux-gnu</param>
    <param name="build.cc">gcc</param>
    <param name="build.cxx">g++</param>
    <param name="uconfig.internal_digitlist">1</param>
    <param name="uconfig.have_parseallinput">1</param>
    <param name="uconfig.format_fastpaths_49">1</param>
 </icuSystemParams>


ICU Initialization returned: U_ZERO_ERROR
Plugin file is: /nix/store/6mg5c3sk550nz2vbblfk6g4l73f87737-icu4c-52.1/lib/icu/icuplugins52.txt
```
