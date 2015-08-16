From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Splitting Calligra Suite into multiple packages
Date: Sun, 16 Aug 2015 03:17:10 +0000
Message-ID: <9238.c131484455@nixpkgs.nixlore.dev>
In-Reply-To: <9238@nixpkgs.nixlore.dev>
References: <9238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9238#issuecomment-131484455
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Separating packages by hand like that could be 
tricky. KDE guys love frameworks, and your splitting 
code could break newer releases. However, if the 
build system itself lets you build applications 
separately, then it makes sense to rely on upstream 
for splitting the package.

I wouldn't do it as a multiple-output derivation 
though. Just make the meta-package propagate all 
the separate calligra application packages.
