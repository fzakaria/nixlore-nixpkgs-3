From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumo: init at 1.9.0-alpha
Date: Sat, 10 Nov 2018 12:03:54 +0000
Message-ID: <44076.c437579205@nixpkgs.nixlore.dev>
In-Reply-To: <44076@nixpkgs.nixlore.dev>
References: <44076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44076#issuecomment-437579205
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought it wasn't allowed :), I think injecting it in callPackage makes sense. But it does work for both nodejs 8 and 10, I used `nodejs-10_x` on my computer as well. 

That darwin build failed, the platforms = all was a mistake. If I have darwin with nix, I'll try to debug it later, so I'll change it, targeting linux only for now.

So 3 things, I remove the patch, remove platform =all to linux and add the inject override. Squash and push.
