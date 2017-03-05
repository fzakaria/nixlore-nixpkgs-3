From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: 2.1.0 -> 2.2.0
Date: Sun, 05 Mar 2017 03:00:05 +0000
Message-ID: <22710.c284201398@nixpkgs.nixlore.dev>
In-Reply-To: <22710@nixpkgs.nixlore.dev>
References: <22710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22710#issuecomment-284201398
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple of pointers:

 - you probably want ```wrapQtProgram``` instead of ```wrapProgram```
 - ```qt5.callPackage``` didn't work because the default version used to be 5.6 and openshot requires 5.7
 - default qt is now 5.7
 - ```qt.callPackage``` has changed to ```libsForQt5.callPackage``` (as well as libsForQt55, 56 and 57)
