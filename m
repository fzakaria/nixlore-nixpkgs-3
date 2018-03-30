From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Fri, 30 Mar 2018 07:49:05 +0000
Message-ID: <33673.c377469632@nixpkgs.nixlore.dev>
In-Reply-To: <33673@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#issuecomment-377469632
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jupyter refuses to start when the noteBookdir does't exist, the folder existence could be check during the rebuild instead. I would like to use jupyter qtconsole with a sagemath kernel.
I am not sure how a kernel looks like, I believe it's a json file /nix/store/5i230cg5mixkdg6ah422fw783ahb2d27-sage-8.1/share/jupyter/kernels/sagemath/kernel.json ?

The definition of the  kernel is not crystal clear for a jupyter noob like me (do we really need to specify icons xD ?):
 ```
{
          python3 = let
            env = (pkgs.python3.withPackages (pythonPackages: with pythonPackages; [
                    ipykernel
                    pandas
                    scikitlearn
                  ]));
          in {
            displayName = "Python 3 for machine learning";
            argv = [
              "$ {env.interpreter}"
              "-m"
              "ipykernel_launcher"
              "-f"
              "{connection_file}"
            ];
            language = "python";
            logo32 = "$ {env.sitePackages}/ipykernel/resources/logo-32x32.png";
            logo64 = "$ {env.sitePackages}/ipykernel/resources/logo-64x64.png";
          };
```
Thanks for the PR
