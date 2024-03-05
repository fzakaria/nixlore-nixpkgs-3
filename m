From: "mahe-ymc" <mahe-ymc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Important) ib-tws: out of date
Date: Tue, 05 Mar 2024 19:47:22 +0000
Message-ID: <40784.c1979514131@nixpkgs.nixlore.dev>
In-Reply-To: <40784@nixpkgs.nixlore.dev>
References: <40784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40784#issuecomment-1979514131
X-GitHub-Login: mahe-ymc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like we need to update the package to extract the jar from a .sh install script instead of expecting it to be directly downloaded.

That's true, at the end of the .sh file is a .tar.gz postfixed. Can be extracted by 
```
tail -3014990c tws-latest-linux-x64.sh > sfx_archive.tar.gz
```
Exact byte number can be read from .sh in the first place.
