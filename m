From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: make machine configuration configurable
Date: Sun, 21 Apr 2019 00:33:25 +0000
Message-ID: <59225.c485205286@nixpkgs.nixlore.dev>
In-Reply-To: <59225@nixpkgs.nixlore.dev>
References: <59225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59225#issuecomment-485205286
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like those platform flags are really needed for single lib gcc. Adding the ```--with-``` flags back in seems to fix it. We wouldn't have this problem if only libgcc was built separately from gcc!
