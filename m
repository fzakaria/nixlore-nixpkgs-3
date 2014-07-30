From: "Gohla" <Gohla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generated systemd service contains line that is too long
Date: Wed, 30 Jul 2014 03:11:11 +0000
Message-ID: <3403.c50568776@nixpkgs.nixlore.dev>
In-Reply-To: <3403@nixpkgs.nixlore.dev>
References: <3403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3403#issuecomment-50568776
X-GitHub-Login: Gohla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cstrahan on the #nixos IRC channel showed me a workaround, create an environment with all the required packages and use that instead:

```
services.jenkins.packages =
  let env = pkgs.buildEnv {
    name = "jenkins-env";
    pathsToLink = [ "/bin" ];
    paths = [
      # defaults
      pkgs.stdenv pkgs.git pkgs.jdk pkgs.openssh pkgs.nix
      # put your packages here:
      # ...
    ];
  };
  in [ env ];
```
