From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stellarium broken?
Date: Thu, 03 Mar 2016 16:10:48 +0000
Message-ID: <13582.c191830114@nixpkgs.nixlore.dev>
In-Reply-To: <13582@nixpkgs.nixlore.dev>
References: <13582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13582#issuecomment-191830114
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stellarium should use `qt5.callPackage` rather than depending on `qt5Full`. All executables should be wrapped with `wrapQtProgram` from `makeQtWrapper`.
