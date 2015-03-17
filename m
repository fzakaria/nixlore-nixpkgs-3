From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Darwin case for java.swt
Date: Tue, 17 Mar 2015 11:53:36 +0000
Message-ID: <6815.c82301118@nixpkgs.nixlore.dev>
In-Reply-To: <6815@nixpkgs.nixlore.dev>
References: <6815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6815#issuecomment-82301118
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, however I'd like to handle this better as I'm seeing more cases like this lately. So better give a good sample for the future. Can we have a map stdenv.system -> url/sha ? Something like:

```
let
  archmap = { "x86-64-linux" = { arch = "..."; sha = "..."; }; ... };
  metadata = assert archmap ? ${stdenv.system}; archs.${stdenv.system};
in ...
```
