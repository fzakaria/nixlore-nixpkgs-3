From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build during evaluation
Date: Sat, 11 Nov 2017 23:28:08 +0000
Message-ID: <29774.c343701701@nixpkgs.nixlore.dev>
In-Reply-To: <29774@nixpkgs.nixlore.dev>
References: <29774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29774#issuecomment-343701701
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not fixed.  For the gcc-7 jobset I now worked around it by starting with `release-small` which doesn't seem to have this problem.  Also, in the nixpkgs staging job this doesn't happen, so it must be something specific for `release-combined`.  I see things like
> defaultConfig = builtins.fromJSON (readFile "${pkgs.mattermost}/config/config.json")
