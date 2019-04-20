From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcs: fix darwin build
Date: Sat, 20 Apr 2019 09:05:03 +0000
Message-ID: <59702.c485073989@nixpkgs.nixlore.dev>
In-Reply-To: <59702@nixpkgs.nixlore.dev>
References: <59702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59702#issuecomment-485073989
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can make rcs build by setting USER to the result of id -un.

Possible upstreamable solution: Remove the call to getlogin_r in getusername (src/b-excwho.c). This could fix other cases too, like 'sudo -u anotheruser rcs ...'. (Or maybe not, and it'll break other things. I didn't look or think too carefully. =X)

I'm glad you were able to find the cause for the build weirdness. I guess `nix-shell --pure` isn't so pure after all. ;P
