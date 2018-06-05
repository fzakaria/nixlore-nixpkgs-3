From: "praduca" <praduca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups does not detect my wireless printer
Date: Tue, 05 Jun 2018 14:00:14 +0000
Message-ID: <5409.c394719945@nixpkgs.nixlore.dev>
In-Reply-To: <5409@nixpkgs.nixlore.dev>
References: <5409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5409#issuecomment-394719945
X-GitHub-Login: praduca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that i have found the solution. The problem is that apparently avahi's local hostname resolution at `.local` domain is not enabled by default, so one need to install nss-mdns to enable it. After changing my avahi config to 
```
avahi = {
  enable = true;
  nssmdns = true;
 };
```
I can now detect and install my l355, either from cups or from the system settings applet (gnome3) :)

Please note that i am using the unstable channel, so it can not work under older versions.

Also, i found info on this document stating that the same problem (dnssd uri detected correctly but the printer can't be reached) can occur if the UDP port 5353 is blocked on the client machine.  Not sure if the same port applies to NixOS (the doc is an article about Avahi on ArchLinux). Cited article [here.](https://wiki.archlinux.org/index.php/Avahi#Hostname_resolution)

Maybe one could make the install of this avahi capability better described (a mention on the manual can be nice, it's not clear that some network/shared printers need it) , or better yet, change nss-mdns to be enabled/installed by default with avahi.
