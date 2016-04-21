From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numpy/scipy/sqlalchemy: allow defaultversions to be configured
Date: Thu, 21 Apr 2016 21:55:05 +0000
Message-ID: <14833.c213128309@nixpkgs.nixlore.dev>
In-Reply-To: <14833@nixpkgs.nixlore.dev>
References: <14833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14833#issuecomment-213128309
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so I looked again at what you had posted and I see what newpkgs is. And although rather convoluted, the overrides did allow me to set the versions of the packages. However, they don't (oddly enough) fix the top-level binding. As in, if I inform nixpkgs that `self.numpy` should be `numpy_1_9`, and then I build `newpkgs.pythonPackages.numpy`, it still builds numpy version 1.10. On the other hand, if I build scipy, which depends on numpy, it uses numpy 1.9 as a dependency. I'm sure I could override things in an even more convoluted fashion, but I wonder if it wouldn't be so bad to take the straightforward approach of setting default versions of these packages. Another downside is that you have to override separately each python package set (e.g. `python27Packages`, `python34Packages`, etc).

If that's strongly opposed, I'd still like to add the expression for version 1.9 of numpy, sqlalchemy version 9, and other changes.
