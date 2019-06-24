From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt macdeploytool complains about not finding qmlimportscanner
Date: Mon, 24 Jun 2019 12:06:12 +0000
Message-ID: <63093.c504981375@nixpkgs.nixlore.dev>
In-Reply-To: <63093@nixpkgs.nixlore.dev>
References: <63093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63093#issuecomment-504981375
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the issue. The problem is this line:
https://github.com/qt/qttools/blob/5.12/src/macdeployqt/shared/shared.cpp#L1258

...since `QLibraryInfo::location(QLibraryInfo::Qml2ImportsPath)` is returning `/nix/store/iig4cmj9141scr7bb0b32ns4rlcl16kz-qtbase-5.12.0/lib/qt-5.12/qml`, which is incorrect. I think lines 1258-1260 can be discarded altogether since without `-importPath` the tool is still correctly using `QML2_IMPORT_PATH`, which is a better way of passing the import paths, since inside Nix we actually need multiple import paths anyways due to the modularized Qt installation.

Would you be happy @matthewbauer to extend the patch with such a modification?
