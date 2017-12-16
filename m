From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Daedalus wallet
Date: Sat, 16 Dec 2017 12:10:16 +0000
Message-ID: <32516.c352179607@nixpkgs.nixlore.dev>
In-Reply-To: <32516@nixpkgs.nixlore.dev>
References: <32516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32516#issuecomment-352179607
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried with `yarn2nix`. I modified the `yarn.lock` file a little bit. The derivation expression:
```
{lib, pkgs, ...}:
with (import /home/jluttine/Workspace/yarn2nix { inherit pkgs; });
mkYarnPackage rec {
  name = "${pname}-${version}";
  pname = "daedalus";
  version = "0.8.0";
  src = /home/jluttine/Workspace/daedalus;
  packageJson = /home/jluttine/Workspace/daedalus/package.json;
  yarnLock = /home/jluttine/Workspace/daedalus/yarn.lock;
}
```

Modified yarn.lock file: https://gist.github.com/jluttine/a577e815d17fc2ae71344c820986fb32

However, I get the following error:
```
[1/4] Resolving packages...
error Couldn't find any versions for "aes-js" that matches "2.1.1" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
```

It seems that the packages aren't found for some reason. I also asked on yarn2nix repo about this: https://github.com/moretea/yarn2nix/issues/49

Any ideas?
