From: "arizonahanson" <arizonahanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Onboard fails to start
Date: Sat, 08 Jun 2019 16:30:05 +0000
Message-ID: <43675.c500137977@nixpkgs.nixlore.dev>
In-Reply-To: <43675@nixpkgs.nixlore.dev>
References: <43675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43675#issuecomment-500137977
X-GitHub-Login: arizonahanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am commenting here because this same symptom is seen again with the onboard package.  However, I believe the cause is different.  I think this is the same issue as resolved in this MR:
https://github.com/NixOS/nixpkgs/pull/59968/commits/184f7f2ad857fef2bb1992d2018329b37c8ff9f0

I was able to fix this in my system by overriding attribute strictDeps, setting it to false.
