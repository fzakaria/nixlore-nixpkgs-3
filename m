From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Truecrypt(?) fails to build on nixos-unstable
Date: Mon, 11 Sep 2017 10:11:45 +0000
Message-ID: <29232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29232
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cannot `nixos-rebuild switch` (or `boot` in my case) because truecrypt fails to build. Though, the cause seems _not_ to be truecrypt itself.

### Steps to reproduce

nixos-rebuild with `truecrypt` installed.

## Technical details

* System: 17.09pre113138.96457d26dd (Hummingbird)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: "18.03pre114421.799435b7ca"
* Sandboxing enabled: build-use-sandbox = true

---

Quickfix: If one has `cryptsetup` installed - it can mount truecrypt volumes.

---

```
/nix/store/7r1kaq6anyxriyp5gcmw78v04i5jhigx-wxGTK-2.8.12.1/include/wx-2.8/wx/dynarray.h:829:5: note: in expansion of macro 'WX_DEFINE_EXPORTED_TYPEARRAY_PTR'
     WX_DEFINE_EXPORTED_TYPEARRAY_PTR(T, name, wxBaseArrayPtrVoid)
     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/7r1kaq6anyxriyp5gcmw78v04i5jhigx-wxGTK-2.8.12.1/include/wx-2.8/wx/radiobox.h:25:1: note: in expansion of macro 'WX_DEFINE_EXPORTED_ARRAY_PTR'
 WX_DEFINE_EXPORTED_ARRAY_PTR(wxToolTip *, wxToolTipArray);
 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/7r1kaq6anyxriyp5gcmw78v04i5jhigx-wxGTK-2.8.12.1/include/wx-2.8/wx/valtext.h: In member function 'bool wxTextValidator::CheckValidator() const':
/nix/store/7r1kaq6anyxriyp5gcmw78v04i5jhigx-wxGTK-2.8.12.1/include/wx-2.8/wx/debug.h:194:43: warning: typedef 'wxDummyCheckInt' locally defined but not used [-Wunused-local-typedefs]
     #define wxFORCE_SEMICOLON typedef int wxDummyCheckInt
                                           ^
/nix/store/7r1kaq6anyxriyp5gcmw78v04i5jhigx-wxGTK-2.8.12.1/include/wx-2.8/wx/debug.h:224:9: note: in expansion of macro 'wxFORCE_SEMICOLON'
         wxFORCE_SEMICOLON /* just to force a semicolon */
         ^~~~~~~~~~~~~~~~~
/nix/store/7r1kaq6anyxriyp5gcmw78v04i5jhigx-wxGTK-2.8.12.1/include/wx-2.8/wx/debug.h:186:38: note: in expansion of macro 'wxCHECK2_MSG'
 #define wxCHECK_MSG(cond, rc, msg)   wxCHECK2_MSG(cond, return rc, msg)
                                      ^~~~~~~~~~~~
/nix/store/7r1kaq6anyxriyp5gcmw78v04i5jhigx-wxGTK-2.8.12.1/include/wx-2.8/wx/valtext.h:103:9: note: in expansion of macro 'wxCHECK_MSG'
         wxCHECK_MSG( m_validatorWindow->IsKindOf(CLASSINFO(wxTextCtrl)), false,
         ^~~~~~~~~~~
Resources.cpp: In static member function 'static std::string TrueCrypt::Resources::GetLanguageXml()':
Resources.cpp:52:3: error: narrowing conversion of '239' from 'int' to 'char' inside { } [-Wnarrowing]
   };
   ^
Resources.cpp:52:3: error: narrowing conversion of '187' from 'int' to 'char' inside { } [-Wnarrowing]
Resources.cpp:52:3: error: narrowing conversion of '191' from 'int' to 'char' inside { } [-Wnarrowing]
Resources.cpp:52:3: error: narrowing conversion of '226' from 'int' to 'char' inside { } [-Wnarrowing]
Resources.cpp:52:3: error: narrowing conversion of '128' from 'int' to 'char' inside { } [-Wnarrowing]
Resources.cpp:52:3: error: narrowing conversion of '166' from 'int' to 'char' inside { } [-Wnarrowing]
make[1]: *** [/tmp/nix-build-truecrypt-7.1a.drv-0/truecrypt-7.1a-source/Build/Include/Makefile.inc:21: Resources.o] Error 1
make: *** [Makefile:269: all] Error 2
builder for ‘/nix/store/dc3141zkd233bd8b1q105f9vcnzysl5g-truecrypt-7.1a.drv’ failed with exit code 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29232
