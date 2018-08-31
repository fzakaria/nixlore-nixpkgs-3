From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Dont use obsolete platform aliases
Date: Fri, 31 Aug 2018 20:19:11 +0000
Message-ID: <45820.c417778536@nixpkgs.nixlore.dev>
In-Reply-To: <45820@nixpkgs.nixlore.dev>
References: <45820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45820#issuecomment-417778536
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I definitely agree in having `stdenv.fooPlatform` is better in place of a top-level `fooPlatform` reference. The reason being that say, a package `foo` having:
```
{ stdenv, hostPlatform, /* whatever */ } :
stdenv.mkDerivation {
   /* whatever that uses hostPlatform */
}
````

suggests that one might be able to use `.override` like this:
````
# WRONG CODE!
foo.override { hostPlatform = /* whatever */; }
````

But as far as I know the result of that wouldn't do the right thing. (`stdenv` would still have an unchanged `hostPlatform`).
