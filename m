From: "JohnLumby" <JohnLumby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox headless fails to build in unstable
Date: Wed, 06 Dec 2017 17:00:26 +0000
Message-ID: <32199.c349705226@nixpkgs.nixlore.dev>
In-Reply-To: <32199@nixpkgs.nixlore.dev>
References: <32199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32199#issuecomment-349705226
X-GitHub-Login: JohnLumby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems they forget one file when converting from use of NOREF to their new RT_NOREF[n]

You could fix it like this  (worked for me YMMV)

`mv src/VBox/HostServices/SharedClipboard/x11-stub.cpp src/VBox/HostServices/SharedClipboard/x11-stub.cpp.orig;
sed -e '/^[ 	]*NOREF([^,)]\{1,\})/ s/NOREF/RT_NOREF1/' src/VBox/HostServices/SharedClipboard/x11-stub.cpp.orig | sed -e '/^[ 	]*NOREF([^,)]\{1,\},[^,)]\{1,\})/ s/NOREF/RT_NOREF2/' | sed -e '/^[ 	]*NOREF([^,)]\{1,\},[^,)]\{1,\},[^,)]\{1,\})/ s/NOREF/RT_NOREF3/' | sed -e '/^[ 	]*NOREF([^,)]\{1,\},[^,)]\{1,\},[^,)]\{1,\},[^,)]\{1,\})/ s/NOREF/RT_NOREF4/' > src/VBox/HostServices/SharedClipboard/x11-stub.cpp; diff -w src/VBox/HostServices/SharedClipboard/x11-stub.cpp.orig src/VBox/HostServices/SharedClipboard/x11-stub.cpp;`
