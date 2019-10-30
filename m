From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deeptools: init at 3.3.1
Date: Wed, 30 Oct 2019 22:01:46 +0000
Message-ID: <70995.c548131488@nixpkgs.nixlore.dev>
In-Reply-To: <70995@nixpkgs.nixlore.dev>
References: <70995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70995#issuecomment-548131488
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again for helping me out with this one @jonringer . I've added python3 as a parameter, and used `with` to retrieve back the python dependencies in the build. Hope this was what you meant ?

I also wonder if I should do something like this:

```nix
{ lib
, python
}:
let
  py = python.pkgs;
in
py.buildPythonApplication rec {
 /* .. */
}
```
Or if that is too much? Anyways, learned a lot playing around with this :-)
