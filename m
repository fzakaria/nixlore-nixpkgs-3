From: "skyvine" <skyvine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt Creator can't locate Qt libraries
Date: Fri, 10 Mar 2017 17:48:14 +0000
Message-ID: <23562.c285736694@nixpkgs.nixlore.dev>
In-Reply-To: <23562@nixpkgs.nixlore.dev>
References: <23562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23562#issuecomment-285736694
X-GitHub-Login: skyvine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... ok, I agree that it doesn't make sense to automatically make libraries available for use even if the authors of the original program intended that way; qtcreator fits awkwardly into Nix because the authors of the program did not create a pure application. I take it the reason that it's able to locate my compiler with no problems is because the compiler path is "hardcoded" (by the machine) somewhere in /nix/store/hash-qtcreator-version/?

I started working on a wrapper script like you said, but then I started thinking about how this solution scales. Sure, this will give me access to qt but this doesn't really help if I build an application that depends on many different packages. I certainly don't want to have to write a separate wrapper for every project that I create.

I think that setting the LIBS argument as in the original post is actually the best solution, except for one problem: I don't want to have the hash code hardcoded into the configuration. I'd like to be able to build this project on any machine, not just my current workstation, but if I go to an earlier version of Nix which has compatible, but different, software then I would need to change the hash codes for all of my dependencies.

When writing nix expressions I can get the path to a package from a variable. I'm wondering if I can get the same functionality inside of qtcreator's .proj file. My first thought is to wrap qtcreator with a script that iterates through all of the packages that are currently active on the system and set environment variables with the following naming scheme: NIX_PKG_PATH_${prog_name}. That way I can say `LIBS += -L$NIX_PKG_PATH_QT5FULL/lib` Based on you experience with Nix, does this sound like a reasonable approach?
