From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: find -perm /mode doesn't work on Darwin
Date: Tue, 01 Sep 2015 21:36:48 +0000
Message-ID: <9044.c136868413@nixpkgs.nixlore.dev>
In-Reply-To: <9044@nixpkgs.nixlore.dev>
References: <9044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9044#issuecomment-136868413
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes the issue is that patch-shebangs.sh depends on the new
> findutils which isn't available during stage2. I also don't see
> the findutils being installed during the various stages of the
> darwin stdenv. It's a bit of a chicken and egg problem since the
> installation of findutils probably depends on the patch-shebang
> script.

Shouldn't the find (or whole findutils) be somehow part of the
bootstrapping tools instead of depending on host OS programs?
E.g. busybox has a find applet.  Or is that one not suitable?  Or we
don't use busybox for bootstrapping?
