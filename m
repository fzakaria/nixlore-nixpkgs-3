From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.fcitx-qt5: fix build
Date: Tue, 30 Jul 2019 02:47:03 +0000
Message-ID: <65571.c516237886@nixpkgs.nixlore.dev>
In-Reply-To: <65571@nixpkgs.nixlore.dev>
References: <65571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65571#issuecomment-516237886
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did you see my comment https://github.com/NixOS/nixpkgs/issues/65547#issuecomment-516009892, setting `qmakeFlags+=" PLUGINDIR=$out/$qtPluginPrefix"` can replace 
 ```
substituteInPlace platforminputcontext/cmake_install.cmake \
      --replace ${qtbase.out} $out
``` 
in my short experiment and looks cleaner than a substitute.  Maybe qt5.mkDerivation should set it as well.
