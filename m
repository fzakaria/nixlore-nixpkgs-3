From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pygit2: 0.23.1 -> 0.24.0
Date: Sun, 05 Jun 2016 07:59:58 +0000
Message-ID: <15986.c223798872@nixpkgs.nixlore.dev>
In-Reply-To: <15986@nixpkgs.nixlore.dev>
References: <15986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15986#issuecomment-223798872
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking at this. I would think that six is actually needed during runtime, in order to be able to use it with say Python 3.x. Therefore, instead of adding it to `buildInputs` it should probably added `propagatedBuildInputs`. Try if the package actually works with all Python interpreters.
