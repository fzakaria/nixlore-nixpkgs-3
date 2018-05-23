From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: fixes extraCommands for mkRootLayer.
Date: Wed, 23 May 2018 08:32:21 +0000
Message-ID: <40947.c391265741@nixpkgs.nixlore.dev>
In-Reply-To: <40947@nixpkgs.nixlore.dev>
References: <40947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40947#issuecomment-391265741
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your investigation!

I think your patch is not working since the `extraCommands` would not be present in the `mkRootLayer` build environment: the image is built because `extraCommands` are not evaluated :)
This is why a `run-as-root` script is created in the `mkRootLayer` function. So you should also create such kind of script for the `extraCommands` attribute.

Regarding the regression test, you could also reproduce with this expression (which is maybe more close to the issue since is not related to `buildImageWithNixDb`)
```
runAsRootExtraCommands = buildImage {
    name = "runAsRootExtraCommands";
    contents = [ pkgs.coreutils ];
    runAsRoot = ''echo "(runAsRoot)" > runAsRoot'';
    extraCommands = ''echo "extraCommand" > extraCommands'';
  };
```
At run time, we could check these files exist:
```
docker run runasrootextracommands cat extraCommands
docker run runasrootextracommands cat runAsRoot
```
