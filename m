From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: myEnvFun is broken
Date: Mon, 08 Dec 2014 18:31:58 +0000
Message-ID: <5111.c66161631@nixpkgs.nixlore.dev>
In-Reply-To: <5111@nixpkgs.nixlore.dev>
References: <5111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5111#issuecomment-66161631
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue appeared for all my environments. The simplest kind of example that I had tested was this:

```
myEnv = pkgs.myEnvFun {
  name = "myenv";
  buildInputs = [ pythonPackages.python ];
};
```

However, it seems that the problem is solved. All my environments work without the before mentioned error message. I'm not using myEnvFun regularly (most of the time I use `nix-shell`). So, unfortunately, I don't know which update fixed it exactly.
