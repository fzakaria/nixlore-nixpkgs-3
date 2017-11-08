From: "kyren" <kyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netatalk: 3.1.7 -> 3.1.11
Date: Wed, 08 Nov 2017 20:21:21 +0000
Message-ID: <31377.c342947091@nixpkgs.nixlore.dev>
In-Reply-To: <31377@nixpkgs.nixlore.dev>
References: <31377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31377#issuecomment-342947091
X-GitHub-Login: kyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I've added `perl` and `python2` to `nativeBuildInputs`, and that actually fixes all of the included utility scripts except for `afpstats.py`, which does not work because it requires the python library for dbus.  There was also a travis build failure before my latest commit that I'm not entirely sure about yet.

In case it wasn't obvious though this is my first nixpkgs PR, and I feel like I'm a bit out of my depth.  I'm not sure exactly how to fix `afpstats.py`, I know that I need to add a runtime dependency on python2Packages.dbus... somehow, but I wasn't able to figure it out.  I'm also not sure whether I added the correct version of python to `nativeBuildInputs`, I mean the scripts work, but should it have been python27 instead of python2?
