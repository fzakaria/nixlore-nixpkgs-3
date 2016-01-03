From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP] Make GCC 5.x the default
Date: Sun, 03 Jan 2016 15:11:33 +0000
Message-ID: <8729.c168504760@nixpkgs.nixlore.dev>
In-Reply-To: <8729@nixpkgs.nixlore.dev>
References: <8729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8729#issuecomment-168504760
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ati-drivers will not compile using gcc5 at the moment. Ubuntu had to patch their package to force compilation with gcc4 https://bugs.launchpad.net/ubuntu/+source/fglrx-installer/+bug/1493888/comments/215.
So ati-drivers will need to depend on gcc49 instead of gcc5 until it is fixed.
`ati_drivers_x11 = callPackage ../os-specific/linux/ati-drivers {
    stdenv = overrideCC stdenv gcc49;
  };`
in all-packages.nix would do it?
