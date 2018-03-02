From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xcodebuild license check fails inside builds on MacOs
Date: Fri, 02 Mar 2018 20:09:37 +0000
Message-ID: <36221.c370038673@nixpkgs.nixlore.dev>
In-Reply-To: <36221@nixpkgs.nixlore.dev>
References: <36221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36221#issuecomment-370038673
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general we just remove these checks:

https://github.com/NixOS/nixpkgs/blob/e51a982fec5f2017ac8d8ee1594996e4349083c2/pkgs/development/libraries/qt-5/5.9/qtbase.patch#L456-L468

The ideal solution is to use Facebook's open source "xcbuild". I know that it doesn't always work well (some projects depend on weird xcodebuild configs). We can look into supporting native xcodebuild but remember that MacOS does not come with XCode installed by default.
