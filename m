From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freerdpUnstable build error
Date: Fri, 15 May 2015 19:36:39 +0000
Message-ID: <7841.c102504077@nixpkgs.nixlore.dev>
In-Reply-To: <7841@nixpkgs.nixlore.dev>
References: <7841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7841#issuecomment-102504077
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is what stops it: `CMake Error at channels/client/CMakeLists.txt:27 (list):
  list sub-command REMOVE_DUPLICATES requires list to be present.` _(Found by `kdiff3 http://hydra.nixos.org/build/22237176/nixlog/1/raw http://hydra.nixos.org/build/22026054/log/raw`.)_

I skimmed what's changed between last success and first failure on Hydra, but I saw nothing related. https://github.com/NixOS/nixpkgs/compare/7021988dd1d7b5b4e2abf852fee872085ab892da...aef701babc933a2d8a4059029f81743ab4a555b5
