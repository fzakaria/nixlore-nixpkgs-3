From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ctypes.util.find_library() is broken on Python 3.4, 3.5
Date: Mon, 11 Sep 2017 12:34:49 +0000
Message-ID: <29154.c328515250@nixpkgs.nixlore.dev>
In-Reply-To: <29154@nixpkgs.nixlore.dev>
References: <29154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29154#issuecomment-328515250
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh that's what I did today because I noticed my mistake. I have checked out release-17.09 (at commit 64a563f15b120c76d1379148e5dc6035d6ca9ee8) and then reverted a7ddca6. Doing so makes cffi build on python 3.4 but not on python 3.5. I am now building cffi on python 3.5 with d64e798c822343ab1bfe902c905f6fa460e61db7 reverted.
