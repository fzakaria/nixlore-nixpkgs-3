From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ripgrep-all: Doesn't explicitly reference dependencies such as zip/unzip and tesseract
Date: Tue, 17 Dec 2019 20:25:02 +0000
Message-ID: <75735.c566734459@nixpkgs.nixlore.dev>
In-Reply-To: <75735@nixpkgs.nixlore.dev>
References: <75735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75735#issuecomment-566734459
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Point 3 is already there. `rga` will look for executables in the `$PATH`, so it shouldn't necessary to pin it to a folder (especially since there are multiple ways to install binaries).

Point 1 and 2 can be made available by doing something similar to what's done here: https://github.com/NixOS/nixpkgs-channels/blob/7d5375ebf4cd417465327d7ab453687fd19663c9/pkgs/applications/science/robotics/gazebo/default.nix#L11

...by then using `makeWrapper` and prepending to the `$PATH` the selected binaries. That would also allow for overriding through an overlay.
