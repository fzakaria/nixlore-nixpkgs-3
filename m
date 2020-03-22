From: "cgevans" <cgevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwyddion: 2.48 -> 2.55 (and add options)
Date: Sun, 22 Mar 2020 22:20:44 +0000
Message-ID: <83114.c602285578@nixpkgs.nixlore.dev>
In-Reply-To: <83114@nixpkgs.nixlore.dev>
References: <83114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83114#issuecomment-602285578
X-GitHub-Login: cgevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>But I can't get the python module to work, I keep getting an error: "could not import gtk". I don't understand where the python files are installed, do you?

That sounds like a dependency problem with its dependency on pygtk.  It works for me, but I need to use something like the following: `python27.withPackages (ps: [ps.gwyddion])`.  It may be that gwyddion's mechanism of interfacing with python is somehow escaping Nix's paths, and so works fine if Python 2.7 on the current system has pygtk/etc, but not if python27Packages.gwyddion is installed separately?

I'm primarily testing this in Python, not in the embedded console, as my primary use-case is scripting for consistent batch levelling and conversion, but it looks like the embedded console is also working for me.
