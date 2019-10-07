From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect packages names or versions according to repology
Date: Mon, 07 Oct 2019 20:40:16 +0000
Message-ID: <68531.c539194618@nixpkgs.nixlore.dev>
In-Reply-To: <68531@nixpkgs.nixlore.dev>
References: <68531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68531#issuecomment-539194618
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes me believe that we should have a different mechanism to capture that the source is not part of an official release, maybe something to the effect of:
```
  pname = "foo";
  version = "2019-10-07";
  unstable = true;
```
and in the construction of name in mkDerivation:
```
name = attrs.name or "${attrs.pname}${lib.optionalString unstable "-unstable"}-${attrs.version}";
