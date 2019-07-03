From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: add support for wildcards [WIP]
Date: Wed, 03 Jul 2019 23:24:30 +0000
Message-ID: <64238.c508286384@nixpkgs.nixlore.dev>
In-Reply-To: <64238@nixpkgs.nixlore.dev>
References: <64238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64238#issuecomment-508286384
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a fan of this. I agree that it's unexpected for the entries in the `exes` property to actually be arbitrary unquoted shell inputs.

If anything, we should be updating this code to use the library function for correctly quoting shell strings (I forget offhand what it is but it's in there) instead of just assuming a single quote is sufficient. Granted, an exe with a single quote in it would be rather surprising, but it would currently break the code.

If there's a compelling reason to want to support wildcards then we should expose that as a separate property.
