From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-16.03 under virtualbox: xorg: no screens found
Date: Fri, 08 Jul 2016 15:10:11 +0000
Message-ID: <16641.c231385635@nixpkgs.nixlore.dev>
In-Reply-To: <16641@nixpkgs.nixlore.dev>
References: <16641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16641#issuecomment-231385635
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so I've been going through NixOS versions:

| Version | Works? |
| --- | --- |
| 16.03.900.87fe38f | yes |
| 16.03.923.9e959ce | yes |
| 16.03.931.2f1174b | no |
| 16.03.941.af412f2 | no |
| 16.03.948.a96c308 | no |
| 16.03.973.8bf31d7 | no |

So it looks like it was introduced between 9e959ce6441a3309c2f3e7b07c62f7c681e8eb6f...2f1174b6d0959dee542b6e76c2ca88232dffc7af.

I'm thinking it's from updating virtualbox from 5.0.14 to 5.0.20...

cc @7c6f434c

The issues may have been fixed in 5.0.22, I'm trying to build with that now. I'm also seeing a note at https://www.virtualbox.org/wiki/Downloads

> After the 5.0.16 release, the Guest Additions were updated to support Linux guests with X.Org Server running without root privileges and to fix certain 3D acceleration-related issues. If you experience regressions, please report them in our bugtracker and try to use the 5.0.16 Additions.

For now, I'd say f9e2b4c, 76ebea5, and b984ab1 should be reverted on the 16.03 channel. On unstable, we can experiment with getting 5.0.24 and see if that fixes the problem.
