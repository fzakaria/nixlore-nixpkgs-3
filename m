From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox and VLC segfaults related to QT_PLUGIN_PATH
Date: Fri, 17 Mar 2017 13:37:20 +0000
Message-ID: <9732.c287355471@nixpkgs.nixlore.dev>
In-Reply-To: <9732@nixpkgs.nixlore.dev>
References: <9732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9732#issuecomment-287355471
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is as fixed as it can be. Packages installed from NixOS 16.09 or later do not pollute the system path. Qt packages that follow the instructions in the manual are not sensitive to this problem, either. Packages that were installed with `nix-env -i` before 16.09 will remain broken; there is nothing I can do about that case.
