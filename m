From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: principial linking problems when putting static and dynamic libraries into different directories
Date: Sat, 02 Jan 2016 11:46:19 +0000
Message-ID: <12085.c168383769@nixpkgs.nixlore.dev>
In-Reply-To: <12085@nixpkgs.nixlore.dev>
References: <12085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12085#issuecomment-168383769
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so if .a and .so are in the same directory it works. If they are in different directories it doesn't work. 

However rather than only a simple assumption, it's also a good practical assumption. From an ld implementation view point, it would be a little hard to "merge" directories trying to find a proper order between .a and .so of the same library.

A possibility is the following, it's a little more disk expensive but might work: drv1 has only .so, drv2 has both .a and .so. That should solve the problem for dynamic, and well for static you have to fix a little the build process.
