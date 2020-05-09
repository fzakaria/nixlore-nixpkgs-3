From: "dashmoho" <dashmoho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pelican tests fail
Date: Sat, 09 May 2020 19:26:41 +0000
Message-ID: <83513.c626224245@nixpkgs.nixlore.dev>
In-Reply-To: <83513@nixpkgs.nixlore.dev>
References: <83513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83513#issuecomment-626224245
X-GitHub-Login: dashmoho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was finally able to trace it to pygments update. E.g. I was not able to build pelican on commit abc938446eb28bbe1f040757589e3192a4c10ec6, but was able with previous one. So we can re-import pygments 2.4 or skip those checks for now and wait for next release of pelican. I see that fix for this issue is already in pelican repository.
