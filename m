From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell-extensions-3.28 are broken on unstable
Date: Tue, 03 Apr 2018 12:57:53 +0000
Message-ID: <38377.c378240479@nixpkgs.nixlore.dev>
In-Reply-To: <38377@nixpkgs.nixlore.dev>
References: <38377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38377#issuecomment-378240479
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your suggested fix worked for `apps-menu` at least :) 9a22ff414aef602888f2f903fc3d3d8328b7a8bc

I went with basically adding the code from `export-zips.sh` to `preFixup` to fix the schema problem. Generating the directory structure you quoted above seems the most sane and keeping with upstream. 

Tested things out in a vm with bash, and `user-theme` didn't seem to work there either. So not sure if the problem is non bash. Anyway, adding `gnome-shell-extensions` to `gnome-tweaks` `buildInputs` fixes `user-theme`, so I think that's appropriate.

I should've got everything now, will submit a PR :)
