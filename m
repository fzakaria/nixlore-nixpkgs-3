From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Extension Pack do not use requireFile (to prevent PUEL violations) anymore
Date: Mon, 24 Jun 2013 19:08:22 +0000
Message-ID: <672.c19928467@nixpkgs.nixlore.dev>
In-Reply-To: <672@nixpkgs.nixlore.dev>
References: <672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/672#issuecomment-19928467
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat OK, I will do it.
The extpack revision is used to version binary builds as their result may differ in function of the state of the system on which it has been built.
Per example, if virtualbox releases the extension pack of the 4.2.14 version with buggy dependencies which are statically linked, they will have to release a new build which did not changed any source at all but needs to distinguished of the previous one by some sort of versionning (it seems to be the build number of their CI bot).
I referenced it because this is the name of the file when downloaded from the official page. Also, if virtualbox releases a new build of the same version, the other link/filename would result to a wrong checksum.
