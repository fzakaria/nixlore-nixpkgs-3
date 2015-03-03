From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-ng: 'amazonkaEnv' is broken
Date: Tue, 03 Mar 2015 10:36:33 +0000
Message-ID: <6584.c76922402@nixpkgs.nixlore.dev>
In-Reply-To: <6584@nixpkgs.nixlore.dev>
References: <6584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6584#issuecomment-76922402
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy, when you develop code with `amazonka` packages, how do you use them?

One way to "remedy" the collision in the env builder is to configure

```
ghcEnv.override { ignoreCollisions = true; };
```

where `ghcEnv` is the `ghcWithPackages` environment. This gets rid of the error. I'm not sure whether the environment that comes out of this is safe to use though.
