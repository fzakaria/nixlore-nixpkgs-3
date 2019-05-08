From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leptonica: 1.74.1 -> 1.78.0
Date: Wed, 08 May 2019 22:47:24 +0000
Message-ID: <60392.c490679266@nixpkgs.nixlore.dev>
In-Reply-To: <60392@nixpkgs.nixlore.dev>
References: <60392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60392#issuecomment-490679266
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently building this, but while I do I'm ferreting out the changesets corresponding to the fixes... it's a little complicated because the readme gives hints as to where to find the fixes based on release numbers, but the tags in the git repo don't _totally_ seem to correspond with reality...

https://github.com/DanBloomberg/leptonica/commit/b88c821f8d347bce0aea86d606c710303919f3d2 - includes fix for CVE-2018-3836
https://github.com/DanBloomberg/leptonica/commit/ee301cb2029db8a6289c5295daa42bba7715e99a -  corresponds to CVE-2018-7186
https://github.com/DanBloomberg/leptonica/commit/c1079bb8e77cdd426759e466729917ca37a3ed9f - corresponds to CVE-2018-7247?
https://github.com/DanBloomberg/leptonica/commit/49ecb6c2dfd6ed5078c62f4a8eeff03e3beced3b - corresponds to CVE-2018-7440, depends on CVE-2018-3836 fix
https://github.com/DanBloomberg/leptonica/commit/24cca39cbeafd7943fb6ec723c9c1f525c24eb9f and a couple of commits before and after it correspond to CVE-2018-7441 and maybe CVE-2018-7442, however I'm sceptical that they will be easily cherry-pickable - they are quite wide-ranging.

I'm unable to find the fix for CVE-2017-18196, and on top of this there are a *lot* of potential security issues being worked on in that git repo, none of them having yet made it to CVE status. Most are not portable to 1.74.1, but hopefully most of the above should be?
