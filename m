From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable OverlayFS
Date: Fri, 03 Jun 2016 22:14:07 +0000
Message-ID: <15886.c223707409@nixpkgs.nixlore.dev>
In-Reply-To: <15886@nixpkgs.nixlore.dev>
References: <15886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15886#issuecomment-223707409
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note [CVE-2015-1328](http://people.canonical.com/~ubuntu-security/cve/2015/CVE-2015-1328.html):

> Philip Pettersson discovered a privilege escalation when using overlayfs
> mounts inside of user namespaces. A local user could exploit this flaw to
> gain administrative privileges on the system.

Not sure if all of our kernels are new enough to be unaffected. Need to check that out before we enable overlay mounts in unprivileged containers.
