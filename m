From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package collisions
Date: Tue, 18 Apr 2017 06:18:30 +0000
Message-ID: <9080.c294698328@nixpkgs.nixlore.dev>
In-Reply-To: <9080@nixpkgs.nixlore.dev>
References: <9080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9080#issuecomment-294698328
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this something that should be fixed in nixpkgs? It sounds weird that it is ok for multiple packages to provide the same filenames. Shouldn't the solution be one of the following:
- choose which one of the packages provides the file(s) and remove it from the rest
- separate the common file(s) into its own module used by the other packages
- make the packages conflicting so that only one can be installed at a time

Or is there some reason why collisions are allowed?
