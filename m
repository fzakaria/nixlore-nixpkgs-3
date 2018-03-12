From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxhexeditor: 0.22 -> 0.24
Date: Mon, 12 Mar 2018 07:52:37 +0000
Message-ID: <36832.c372220220@nixpkgs.nixlore.dev>
In-Reply-To: <36832@nixpkgs.nixlore.dev>
References: <36832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36832#issuecomment-372220220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36832&attempt_id=7d164c79-2bc2-4547-b095-e403b4d6bfb0)

Attempted: wxhexeditor

Partial log (click to expand)
```
             ^~~~~~~~
/nix/store/43rwn4kzfcg4i020cdmnijr7089dxk4x-wxwidgets-3.1.0/include/wx-3.1/wx/string.h:3267:13: note: candidate: wxString& wxString::operator+=(unsigned char)
   wxString& operator+=(unsigned char ch) { return *this += wxUniChar(ch); }
             ^~~~~~~~
/nix/store/43rwn4kzfcg4i020cdmnijr7089dxk4x-wxwidgets-3.1.0/include/wx-3.1/wx/string.h:3268:13: note: candidate: wxString& wxString::operator+=(wchar_t)
   wxString& operator+=(wchar_t ch) { return *this += wxUniChar(ch); }
             ^~~~~~~~
make: *** [Makefile:58: src/HexEditorCtrl/wxHexCtrl/wxHexCtrl.o] Error 1
builder for '/nix/store/wgylyy8fv1l248y3dziia504b4nsshqk-wxHexEditor-v0.24.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/wgylyy8fv1l248y3dziia504b4nsshqk-wxHexEditor-v0.24.drv' failed
```
