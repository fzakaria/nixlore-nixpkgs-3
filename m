From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome: can't edit user profile
Date: Thu, 24 Sep 2015 09:00:42 +0000
Message-ID: <10025.c142862144@nixpkgs.nixlore.dev>
In-Reply-To: <10025@nixpkgs.nixlore.dev>
References: <10025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10025#issuecomment-142862144
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not supported in nixos, and probably will never be. Changing full name will change /etc/passwd, which is managed by nixos. Same applies to datetime settings, it's not possible to change them from the desktop, the same reason why nixos disabled systemd-timedated.
Also changing users from the control panel will never be supported.

Everything that changes system stuff imperatively through systemd services is unsupported, in whatever DE.
