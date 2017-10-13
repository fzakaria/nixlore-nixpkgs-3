From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcl: qt4 -> qt5; 1.8.0 -> 1.8.1
Date: Fri, 13 Oct 2017 02:47:27 +0000
Message-ID: <30342.c336335347@nixpkgs.nixlore.dev>
In-Reply-To: <30342@nixpkgs.nixlore.dev>
References: <30342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30342#issuecomment-336335347
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way Qt5 dependencies are specified is different from Qt4. 

1) use ```libsForQt5.callPackage``` instead of regular ```callPackage```.
2) Don't pass "qt59" (due to the item above), instead use the sub attributes from the qt5 attribute set such as qtbase, qtx11extras and so on.
