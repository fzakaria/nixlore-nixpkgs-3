From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuilding virtualbox while a virtual machine is running results into a freeze (of the host)
Date: Thu, 18 Dec 2014 22:10:09 +0000
Message-ID: <5391.c67565947@nixpkgs.nixlore.dev>
In-Reply-To: <5391@nixpkgs.nixlore.dev>
References: <5391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5391#issuecomment-67565947
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ultimately switching configuration should result in an error if the module tree cannot be reliably replaced. However I'm not quite sure how this _should_ be handled correctly. We could handle it during the activation script but I think the best way would if something like `udev` figures out the dependencies of the modules and replace them as soon as they're no longer in use.

The DKMS way is to stop all vbox modules and only if that succeeds it rebuilds the new modules and loads them again.
