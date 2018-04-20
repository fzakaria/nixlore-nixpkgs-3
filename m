From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/types: Fix coercedTo check
Date: Fri, 20 Apr 2018 20:34:29 +0000
Message-ID: <36638.c383214703@nixpkgs.nixlore.dev>
In-Reply-To: <36638@nixpkgs.nixlore.dev>
References: <36638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36638#issuecomment-383214703
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch Pretty sure that's not possible because the value to check occurs in the function argument to those two attributes, and the attributes can in theory be used separately anyways.

A question: I changed the name of `coercedTo` types slightly in the latest commit:
```nix
types.coercedTo str toInt int # "int or string convertible to it"
```

because it makes more sense instead of `"int or string"`. What do you think of this naming? Maybe `"int or string convertible to one"` would be better or even `"int or string convertible to int"`, which would get out of control with bigger type names.
