From: "Blaisorblade" <Blaisorblade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Tue, 23 May 2017 22:35:09 +0000
Message-ID: <1248.c303552124@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-303552124
X-GitHub-Login: Blaisorblade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Let me add my 2 cents.

Let's get back to `127.0.1.1 <my-hostname>`. Some mentioned Debian does it, it seems nobody mentioned why. Apparently, some apps expect that mapping canonical hostnames to an IP, and mapping that IP to an hostname, returns the same hostname. [Some argue those apps are broken, yet Debian still does it.] More apps expect that 127.0.0.1 and localhost map to each other. To have both conditions, you can't map the hostname to 127.0.0.1—but 127.0.1.1 avoids the problem. And it's still a loopback IP!

> pro/contra of resolving the own hostname to the first network interfaces ip instead of 127.0.0.1?

Is that IP constant? If yes, you're good. IIUC that was the standard configuration, back when Unix systems all just had static public IPs.

Quoting from the [Debian Reference](https://www.debian.org/doc/manuals/debian-reference/ch05.en.html#_the_hostname_resolution) on this:

> The Debian Installer creates this entry [the 127.0.1.1 one] for a system without a permanent IP address as a workaround for some software (e.g., GNOME) as documented in the bug #719621.

See also https://lists.debian.org/debian-boot/2005/06/msg00938.html, where this was decided.

EDIT: here's another reference for this behavior: https://serverfault.com/a/490530/29689.
