From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add io.js
Date: Tue, 10 Feb 2015 09:27:08 +0000
Message-ID: <6234.c73668663@nixpkgs.nixlore.dev>
In-Reply-To: <6234@nixpkgs.nixlore.dev>
References: <6234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6234#issuecomment-73668663
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it should suffice to just do the override in `nodePackages`. Don't create another set of packages. You can however add a `iojsPackages = nodePackages.override { nodejs = iojs; }` in all-packages.nix, or something like that.
I'm not even sure that makes sense, what's nodejs used for at build time?
