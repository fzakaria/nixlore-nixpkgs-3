From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanager tries to execute /sbin/modprobe
Date: Sat, 02 Jan 2016 11:51:59 +0000
Message-ID: <12063.c168383959@nixpkgs.nixlore.dev>
In-Reply-To: <12063@nixpkgs.nixlore.dev>
References: <12063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12063#issuecomment-168383959
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

networkmanager is completely broken about finding binaries. It uses the absolute path instead of just looking into `$PATH`, and it does it for every single binary it calls. It's a mess every time we try to update it.

So yes, the solution would be to just use `$PATH` because that's why this great variable exists... instead of using absolute paths.
