From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build bazel on non-NixOS
Date: Fri, 01 May 2020 05:30:36 +0000
Message-ID: <66311.c622255949@nixpkgs.nixlore.dev>
In-Reply-To: <66311@nixpkgs.nixlore.dev>
References: <66311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66311#issuecomment-622255949
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I don't see any effects of that PR. I still got this error trying to build tensorflow with the latest unstable channel. I tried to add the setupHook to tensorflow but it didn't help either:

```
self: super: rec {
  python37 = super.python37.override {
    packageOverrides = python-self: python-super: rec {

       tensorflow   = (python-super.tensorflow_1.override {
          sse42Support = true;
          avx2Support = true;
          fmaSupport = true;
          mklSupport = true;

      }).overrideAttrs (oldAtttrs: rec {
          setupHook = super.writeText "setuphook.sh" ''
            export USER=myuserid
          '';
      });
    };
  };
}
```
