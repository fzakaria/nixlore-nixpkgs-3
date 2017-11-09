From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Qt 5: revert 5.9.2; remove build temporary directory
Date: Thu, 09 Nov 2017 11:49:56 +0000
Message-ID: <31357.c343131843@nixpkgs.nixlore.dev>
In-Reply-To: <31357@nixpkgs.nixlore.dev>
References: <31357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31357#issuecomment-343131843
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the work is just to set `QMAKEPATH` correctly. `fixQtModulePaths` and `fixQtBuiltinPaths` are to clean up other developers' faulty assumptions. Qt developers tend to assume that all of Qt is installed to the same prefix as `qmake` (false) and that it is safe to install new components in the same prefix as `qmake` (also false).
