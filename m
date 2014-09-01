From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Bring back grub update with fixes
Date: Mon, 01 Sep 2014 06:47:36 +0000
Message-ID: <3903.c54024711@nixpkgs.nixlore.dev>
In-Reply-To: <3903@nixpkgs.nixlore.dev>
References: <3903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3903#issuecomment-54024711
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, booting is now possible but there is still an error when using encrypted root fs.

"search --set=drive2 --fs-uuid" don't work because it is set to the uuid of the unencrypted LV which is not present at that point. It gives error: "disk `' not found"
