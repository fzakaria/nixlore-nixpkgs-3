From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli reads in the environment's PYTHONPATH (it should ignore it to avoid issues when you have PYTHONPATH set inside a nix-shell)
Date: Fri, 05 Oct 2018 05:31:22 +0000
Message-ID: <47900.c427250947@nixpkgs.nixlore.dev>
In-Reply-To: <47900@nixpkgs.nixlore.dev>
References: <47900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47900#issuecomment-427250947
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a workaround temporarily:

```nix
        (buildEnv {
          name = "wrapped-awscli-${awscli.version}";
          paths = [ awscli ];
          pathsToLink = [ "/bin" ];
          buildInputs = [ makeWrapper ];
          postBuild = ''
            wrapProgram $out/bin/aws --unset PYTHONPATH
          '';
        })
```

And installing that instead.
