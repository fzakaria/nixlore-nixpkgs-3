From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sushi fails to run
Date: Fri, 12 Feb 2016 18:47:20 +0000
Message-ID: <12106.c183447078@nixpkgs.nixlore.dev>
In-Reply-To: <12106@nixpkgs.nixlore.dev>
References: <12106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12106#issuecomment-183447078
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is because `clutter` (not `clutter-gtk`) is missing `gtk3` as a dependency , so `ClutterGdk-1.0.typelib` isn't generated.

https://github.com/GNOME/clutter/blob/f1ad702309486ff4bd32b7f0456a132893f2c17a/clutter/Makefile.am#L1034L1049
https://github.com/GNOME/sushi/blob/ae264bb1d8d4346b1af1994d671d5644e24ca75a/src/js/ui/mainWindow.js#L27
