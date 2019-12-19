From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet-sdk: Allow multiple packages
Date: Thu, 19 Dec 2019 14:40:22 +0000
Message-ID: <73262.c567516084@nixpkgs.nixlore.dev>
In-Reply-To: <73262@nixpkgs.nixlore.dev>
References: <73262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73262#issuecomment-567516084
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not have time to update the pull request, but stumbled today on a nice nixpkgs function `buildEnv`. Which makes it look like I have tried to reinvent the wheel:
```
  latestCombined = buildEnv {
    name = "dotnet-combined-latest";
    paths = [ sdk_3_1 sdk_2_2 sdk_3_0 sdk_3_1 ];
    pathsToLink = [ "/host" "/packs" "/sdk" "/shared" "/templates" ];
    ignoreCollisions = true;
    postBuild = ''
      cp ${sdk_3_1}/dotnet $out/dotnet
      mkdir $out/bin
      ln -s $out/dotnet $out/bin/
    '';
  };
```
It works a little bit different but simplifies the process a lot.
