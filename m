From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox has no icon in KDE 5 since multiple-outputs merge
Date: Wed, 11 May 2016 18:33:06 +0000
Message-ID: <15171.c218549045@nixpkgs.nixlore.dev>
In-Reply-To: <15171@nixpkgs.nixlore.dev>
References: <15171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15171#issuecomment-218549045
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now fixed in staging by some unrelated changes I made. At least, I thought they were unrelated. I guess not! :smiley: 

# Epilogue

I think I know what triggered this bug and what resolved it, so I will record my (educated) guess here for posterity.

The multiple-outputs merge coincided with the upgrade from Plasma 5.5 to Plasma 5.6, which affects `xembedsniproxy`. Originally, we had Plasma 5.6 with Qt 5.5, but very recently I updated staging to Qt 5.6. I suspect there was a bug with Plasma 5.6 and Qt 5.5. Although Qt 5.5 is technically still supported, I know KDE's CI service always runs the latest Qt release. It's possible that a bug slipped through upstream.
