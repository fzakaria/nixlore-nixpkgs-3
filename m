From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-shell error for go environment
Date: Mon, 23 Feb 2015 15:06:51 +0000
Message-ID: <6538.c75558112@nixpkgs.nixlore.dev>
In-Reply-To: <6538@nixpkgs.nixlore.dev>
References: <6538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6538#issuecomment-75558112
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a problem because the build is being done in the nix store instead of a temp dir. cc @copumpkin as should be interested in a fix here too. Works fine on linux.
Will try to avoid using the $out for all the build stuff, however then I can't test on osx.
