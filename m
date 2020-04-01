From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 01 Apr 2020 19:45:19 +0000
Message-ID: <83896.c607454394@nixpkgs.nixlore.dev>
In-Reply-To: <83896@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#issuecomment-607454394
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Currently in my mind I wonder if php.packages and php.extensions (or php.pkgs and php.exts) is less confusing, but of course that would potentially end up making buildEnv more verbose.
> > 
> > 
> > I think we should typically go for the verbose options. Readability is important. Now, we already use `pkgs` everywhere, so maybe not change that one, but `exts` is...strange.
> 
> I agree - this should be changed. Since we now have `php.packages` I don't see why we wouldn't move `php.packages.exts` to `php.extensions`. However, just to be clear: `exts` was not introduced in this PR - it only moves `phpPackages`, which `exts` was already a part of, to `php.packages`.

It would be nice to separate extensions from command line utilities... It would make it much nicer :D
