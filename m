From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a better pattern for using Nixpkgs config
Date: Sun, 26 Apr 2015 18:53:28 +0000
Message-ID: <7446.c96420245@nixpkgs.nixlore.dev>
In-Reply-To: <7446@nixpkgs.nixlore.dev>
References: <7446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7446#issuecomment-96420245
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sunday, April 26, 2015 10:54:45 William A. Kennington III wrote:

> @Phreedom You wouldn't need a tri-state for the case of a solid qt gui and
> experimental gtk gui. If a user has both gtk & qt support enabled it would
> pick the qt gui unless they did a forceful override of the package. In the
> case where they want gtk only, it might even be nice if packagers added
> warnings about certain features being experimental / scary. Then the end
> user would get the idea that maybe they should enable qt or they can stick
> with experimental.

You are describing a situation where the package has both usegtk and useqt 
flags and they are both enabled. I'm taking about eg experimental gtk gui, 
useqt = false, usegtk = true.

In general I find flags for a specific dependency package(s) a bit too low-level, 
especially for global flags.

And while I don't mind having global flags also for this if can get them 
effectively for free, the real use case is something like withXorg/withGUI = 
false to build a headless machine.  The key difference here is that withGUI 
describes a feature, not a specific lib/dependency. To set withJava=false 
globally, you have to review all the packages in the system closure to see if 
you are dropping something very useful or not because there's no way to tell 
if java is used to eg generate some docs or run tests or it is used to provide 
a major feature.
