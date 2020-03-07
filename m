From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.GlibObjectIntrospection: needs cairo to build test libs
Date: Sat, 07 Mar 2020 16:08:09 +0000
Message-ID: <68115.c596103454@nixpkgs.nixlore.dev>
In-Reply-To: <68115@nixpkgs.nixlore.dev>
References: <68115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68115#issuecomment-596103454
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, now that I see https://github.com/NixOS/nixpkgs/issues/68116 , I can see you wrote there:

> I tried making a package that depends on GlibObjectIntrospection, and got the following error at runtime:
> ...

Meaning that the failure of the tests _correctly_ indicates the package is broken. I'd remove `doCheck = false;` and add to `meta`:

```
    broken = true;
```

And put that nice comment you added before `doCheck`, there.
