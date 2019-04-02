From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mktexpk tries to write to HOME
Date: Tue, 02 Apr 2019 08:47:01 +0000
Message-ID: <58697.c478903077@nixpkgs.nixlore.dev>
In-Reply-To: <58697@nixpkgs.nixlore.dev>
References: <58697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58697#issuecomment-478903077
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, in this case I have `collection-fontsextra` which allegedly includes the font in question. I think it may actually be trying to generate them in the system conf dir, which is read only, and then falling back to the home dir.

Not really sure what should be happening here, e.g. whether these should exist at build time already.
