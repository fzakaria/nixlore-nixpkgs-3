From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numpy/scipy/sqlalchemy: allow defaultversions to be configured
Date: Wed, 20 Apr 2016 14:11:39 +0000
Message-ID: <14833.c212441542@nixpkgs.nixlore.dev>
In-Reply-To: <14833@nixpkgs.nixlore.dev>
References: <14833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14833#issuecomment-212441542
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem (as I see it) is that other packages in the set which use just `self.scipy` or equivalent as a build input, will still use the one defined in the python package set. So if you need a globally consistent version of one of these libraries, that's not going to do it -- unless I'm missing something.
