From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] [WIP/RFC] make-derivation: default name if pname and version are both set
Date: Thu, 07 Jun 2018 19:27:34 +0000
Message-ID: <41627.c395537168@nixpkgs.nixlore.dev>
In-Reply-To: <41627@nixpkgs.nixlore.dev>
References: <41627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41627#issuecomment-395537168
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm starting to come to the conclusion that dropping pname and/or version from pythonpackages is just a bad idea ([people find creative ways to use both](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L10128)), and we should just change the assert to `hasSuffix name "${pname}-${version}"`

@matthewbauer @FRidh
