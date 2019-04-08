From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.cntk: mark as broken with python 3.7
Date: Mon, 08 Apr 2019 14:54:54 +0000
Message-ID: <59178.c480866699@nixpkgs.nixlore.dev>
In-Reply-To: <59178@nixpkgs.nixlore.dev>
References: <59178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59178#issuecomment-480866699
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, that solves the `mpic++` error but then we get the next error:

> ImportError: cannot import name 'GenericMeta' from 'typing'

openmpi should probably remain in `buildInputs` since it is also a run time dependency.
