From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libreoffice build broken in master
Date: Wed, 24 Aug 2016 10:10:55 +0000
Message-ID: <17954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17954
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Libreoffice doesn't build (test failure):

```
$ nix-build -A libreoffice
...
[build BIN] extras
[build MOD] extras
[build ALL] All modules but instset: UnoControls accessibility animations apple_remote avmedia basctl basebmp basegfx basic bean binaryurp bridges canvas chart2 clew cli_ure codemaker comphelper configmgr connectivity cppcanvas cppu cppuhelper cpputools cui dbaccess desktop drawinglayer dtrans editeng embeddedobj embedserv eventattacher extensions external accessories collada2gltf epm hsqldb hyphen libetonyek libfreehand libgltf liblangtag libmspub liborcus libpagemaker libxmlsec lpsolve opencollada rhino ucpp extras filter forms formula fpicker framework helpcompiler hwpfilter i18nlangtag i18npool i18nutil idl idlc io javaunohelper jurt jvmaccess jvmfwk l10ntools librelogo libreofficekit lingucomponent linguistic lotuswordpro o3tl offapi officecfg onlineupdate oovbaapi oox opencl package postprocess pyuno readlicense_oo registry remotebridges reportbuilder reportdesign ridljar rsc sal salhelper sax sc scaddins sccomp scp2 scripting sd sdext setup_native sfx2 shell slideshow smoketest solenv soltools sot starmath stoc store svgio svl svtools svx sw swext sysui test testtools toolkit tools tubes ucb ucbhelper udkapi unodevtools unoidl unoil unotest unotools unoxml ure uui vbahelper vcl winaccessibility wizards writerfilter writerperfect xmerge xmlhelp xmloff xmlreader xmlscript xmlsecurity
[build PRL] CustomTarget/instsetoo_native/install/install.phony
redlineFrame.fodt,fdo69893.odt,fdo70807.odt,fdo75110.odt,fdo75898.odt,shape-textbox.odt,shape-textbox.odt,cp1000071.odt,shape-textbox-vertadjust.odt,shape-textbox-autosize.odt,fdo82191.odt,commented-word.odt,fdo85554.odt,merge-change1.odt,uno-cycle.odt,fdo87448.odt,cp1000115.fodt,tdf90003.odt,tdf97601.odt,tdf83798.odt,tdf90362.fodt,tdf86639.rtf,tdf90883.odt,embedded-data-source.odt,unicodeAltX.odt,draw-anchor-undo.odt,tdf89954.odt,tdf89720.odt,tdf87922.odt,tdf77014.odt,/tmp/nix-build-libreoffice-5.1.5.2.drv-0/libreoffice-5.1.5.2/sw/qa/extras/uiwriter/uiwriter.cxx:2944:SwUiWriterTest::testTdf77014
equality assertion failed
- Expected: 8
- Actual  : 25

tdf92648.docx,tdf96943.odt,tdf88453.odt,tdf88453-table.odt,tdf98987.docx,tdf99004.docx,tdf84695.odt,uiwriter.cxx:2944:Assertion
Test name: SwUiWriterTest::testTdf77014
equality assertion failed
- Expected: 8
- Actual  : 25

Failures !!!
Run: 89   Failure total: 1   Failures: 1   Errors: 0
...
```

http://hydra.nixos.org/build/39050013/nixlog/1/raw
## Technical details
- System: NixOS 16.03
- Nix version: 1.11.2
- Nixpkgs version: 76223aa4b2cc7ebda27a93f00829bd447701740a (latest master as of now)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17954
