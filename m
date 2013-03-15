From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wicd failure
Date: Fri, 15 Mar 2013 08:52:00 +0000
Message-ID: <379.c14949828@nixpkgs.nixlore.dev>
In-Reply-To: <379@nixpkgs.nixlore.dev>
References: <379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379#issuecomment-14949828
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I wasn't getting any import errors when I tested, but I doubt that would be related to any change in dbus. I'll have another look (although probably not this evening). If you could paste the errors you get maybe it turns out to be something familiar.

The initial problem was that the directory where python gobject is placed changed between versions, and the wicd expression needed to be updated to reflect that.

Regarding wrapProgram or wrapPythonPrograms, I'm not sure why the original packager decided to patch the paths in the script templates prior to building rather than wrap the programs with the appropriate paths after it has been installed, but it's complicated enough that I didn't want to experiment with cleaning it up until we had it working again.

After the problem with gobject was fixed I noticed that everything ran, but connecting failed. It took a while to figure out that this was because the daemon needed `ifconfig` on its path. I think the path to it changed from sbin to bin in stdenv (although I didn't confirm this). This was pretty easy to see from /var/log/wicd/wicd.log. It confused me that this threw an error in git/gui.py relating to dbus.

I have a theory: perhaps it uses command line tools as a fallback when it can't do what it needs via dbus, and perhaps f670aa5 fixes the dbus integration which then exposes some other error.

I should also mention that I disabled translations in a brute-force manner just to avoid having to package pybabel, I would like to fix that some day. I also added some extra configuration parameters as required, but made some guesses about what they should be, I find the varlib path particularly confusing: it only seems to be used to copy a file called "WHEREAREMYFILES" into!? It would be great if someone could take a look over theses changes to see if they make any sense. 

@roconnor perhaps you could take a look too, when you get a chance?
