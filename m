From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -i python2 python3 failed due to bin/2to3
Date: Thu, 06 Nov 2014 19:12:17 +0000
Message-ID: <4860.c62033795@nixpkgs.nixlore.dev>
In-Reply-To: <4860@nixpkgs.nixlore.dev>
References: <4860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4860#issuecomment-62033795
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, the problem is with nix-env. I think making them parallel
installable is a matter of removing 2to3 executable from python2.

On Thu, Nov 6, 2014 at 6:58 PM, Sasha Tapfumaneyi notifications@github.com
wrote:

> python3 was not building, I tried and got
> http://pastebin.com/eFHRcbJQ ,
> I tried changing priority of python2 to keep true thinking it was a
> problem of cohabitation between python2 and 3 but i did not work.
> Got on IRC and MichaelRaskin suggested:
> nix-build '' -A python3 -o python3; export PATH="$PWD/python3/bin:$PATH"
> and it worked for me.
> 
> It was suggested that I putted the issue here so i did, and it might help
> someone with the same issue, we a ll google around...
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/4860.

## 

www.debian.org - The Universal Operating System
