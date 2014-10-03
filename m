From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: resume download of curl exits with status code 18
Date: Fri, 03 Oct 2014 10:12:23 +0000
Message-ID: <4350.c57777168@nixpkgs.nixlore.dev>
In-Reply-To: <4350@nixpkgs.nixlore.dev>
References: <4350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4350#issuecomment-57777168
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would add some limit on the number repeats. Did you try using e.g. `--retry 3` instead? Docs say that curl does not retry by default, but I didn't understand if the flag also covers the case of error 18 (in 7.36 man page they just say it retries on _transient_ errors :). It might be good to have that flag in either case.
