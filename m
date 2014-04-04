From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Try to get virtualbox opengl support to work
Date: Fri, 04 Apr 2014 23:00:01 +0000
Message-ID: <1608.c39619736@nixpkgs.nixlore.dev>
In-Reply-To: <1608@nixpkgs.nixlore.dev>
References: <1608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1608#issuecomment-39619736
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may need to know where to get the vbox driver, apparently the commit only addresses the dri.
See here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/xserver.nix#L461
Beware, not sure whether "vboxvideo" or "virtualbox" has to be used here. There may be some mismatch between this and opengl. In the virtualbox-demo, "virtualbox" is used, but in xserver the driverName is "vboxvideo".
