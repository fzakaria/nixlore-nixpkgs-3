From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy on separators in file names in nixpkgs
Date: Wed, 08 Oct 2014 17:33:31 +0000
Message-ID: <4427.c58395585@nixpkgs.nixlore.dev>
In-Reply-To: <4427@nixpkgs.nixlore.dev>
References: <4427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4427#issuecomment-58395585
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, we should quote shell variables by default. Sometimes you want word splitting, but most often not.

Note that the path to the nix store cannot contain spaces, because the linux kernel doesn't handle shebangs with spaces. So one could argue that quoting $out is not needed. But I find quoting shell variables a good practice, so I do it everywhere :-)
