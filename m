From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkvtoolnix: GUI is not being built
Date: Sun, 06 Mar 2016 23:01:41 +0000
Message-ID: <13714.c193012088@nixpkgs.nixlore.dev>
In-Reply-To: <13714@nixpkgs.nixlore.dev>
References: <13714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13714#issuecomment-193012088
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wxwidgets was dropped completely as of 8.2.0.

qt5 packaging has changed since this build was rewritten, it should now use `qt5.qtbase` (not `qt5`, hence it casting a set to a string )

For reference:
https://github.com/triton/triton/blob/master/pkgs/all-pkgs/mkvtoolnix/default.nix
