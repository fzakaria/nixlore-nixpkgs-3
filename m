From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leksah: add the appropriate deps (don't merge)
Date: Tue, 13 Oct 2015 21:41:17 +0000
Message-ID: <10351.c147862213@nixpkgs.nixlore.dev>
In-Reply-To: <10351@nixpkgs.nixlore.dev>
References: <10351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10351#issuecomment-147862213
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, one issue is that we're not clear on why this hook is executed twice. I only added the dependency to `wrapGAppsHook` once and it was executed zero times before.

Also, shouldn't `wrapProgram` make sure that `.${file}-wrapped` doesn't exist prior to wrapping `$file`? Seems like in our case `wrapProgram` being invoked twice actually led to the binary being deleted and  replaced by one of the wrappers.
