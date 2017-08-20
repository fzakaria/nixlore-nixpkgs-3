From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix build
Date: Sun, 20 Aug 2017 14:01:58 +0000
Message-ID: <28421.c323586851@nixpkgs.nixlore.dev>
In-Reply-To: <28421@nixpkgs.nixlore.dev>
References: <28421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28421#issuecomment-323586851
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> change ${qt5.qmake}/bin/qmake" to $NIX_QT5_TMP/bin/qmake", since this is the correct path to find qmake binary.

Thanks for catching this. Referring directly to the store path for `qmake` was never correct.


> removes nativeBuildInputs = [ qt5.qmake ];, which was added by @ttuegel . This change makes rstudio built again. Although I have no idea why removing qt5.qmake from nativeBuildInputs will fix the problem and I am not very sure if this is the correct fix (maybe this breaks cross compiling or something?).

Including the `qt5.qmake` setup hook is required for `qmake` to find Qt during the build. I would be very surprised if the build succeeds without it. However, some builds only use `qmake` to find certain paths and not to do the actual build; possibly that is happening here. If it works, then it works.
