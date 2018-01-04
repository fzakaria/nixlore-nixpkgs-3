From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QML2_IMPORT_PATH is not set by package qtquickcontrols2
Date: Thu, 04 Jan 2018 06:51:37 +0000
Message-ID: <28336.c355211160@nixpkgs.nixlore.dev>
In-Reply-To: <28336@nixpkgs.nixlore.dev>
References: <28336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28336#issuecomment-355211160
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I second this as I just ran across it earlier while trying to build some application. Would be nice if some variant of qt5.full (whatever is appropriate) handled this because I only solved it by some lucky googling and manually setting the variable.

 Maybe there are also other environment variables that are also not being set?
 
There is an existing case of the variable being used in
- https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/sddm.nix#L213 
- https://github.com/NixOS/nixpkgs/blob/b8abd97c3b19f172c21c9d4bb0a3357c89f3b587/pkgs/development/libraries/qt-5/5.9/qtdeclarative.patch
- https://github.com/NixOS/nixpkgs/blob/b8abd97c3b19f172c21c9d4bb0a3357c89f3b587/pkgs/development/libraries/qt-5/5.6/qtdeclarative.patch

but just search for QML2_IMPORT_PATH
