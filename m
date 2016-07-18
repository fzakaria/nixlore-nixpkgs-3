From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocd service: init at 16.5.0
Date: Mon, 18 Jul 2016 14:21:21 +0000
Message-ID: <16273.c233342683@nixpkgs.nixlore.dev>
In-Reply-To: <16273@nixpkgs.nixlore.dev>
References: <16273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16273#issuecomment-233342683
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoa! This is great! I wrote a service for Go.CD which I never open sourced ... it was my first service too :) Nice work! If you'd like, I'd be happy to be a co-maintainer.

### Feel free to ignore the following parts, which I'm extracting from my service.

For some of these, I'm putting them here just in case someone needs them:

One feature I had in my version, which I would be happy to PR to add to this one is being able to specify a config file. This config let you specify attributes about a host, or an auto-registration key. Like this:
``` nix
      agentConfig = mkOption {
        type = types.str;
        default = "";
        example = ''

        agent.auto.register.resources=ant,java
        agent.auto.register.environments=QA,Performance
        agent.auto.register.hostname=Agent01
        '';
        description = ''
          Agent registration configuration.
        '';
      };
```
and in the agent startup:
```
        mkdir -p config
        rm -f config/autoregister.properties
        ln -s "${pkgs.writeText "autoregister.properties" cfg.agentConfig}" config/autoregister.properties

```
I also found it useful to include this in the agent startup, so jobs could call nix-shell:
```
        GO_PATH="''${PATH}";
        source /etc/profile
        export PATH="''${GO_PATH}:''${PATH}";
```
So jobs could install unfree software:
```
        if ! test -f ~/.nixpkgs/config.nix; then
          mkdir -p ~/.nixpkgs/
          echo "{ allowUnfree = true; }" > ~/.nixpkgs/config.nix
        fi
```
Without this one, git seemed to have trouble cloning:
```
        ${pkgs.git}/bin/git config --global --add http.sslCAinfo /etc/ssl/certs/ca-certificates.crt
```
---

Reviewed 10 of 10 files at r1.
Review status: all files reviewed at latest revision, 3 unresolved discussions, some commit checks failed.

---

_[nixos/modules/services/continuous-integration/gocd-agent/default.nix, line 139 [r1]](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-KMyLBlAOKphFlImFvu2:-KMyLBlAOKphFlImFvu3:-1613153731) ([raw file](https://github.com/nixos/nixpkgs/blob/606ad55929bad3beada87e28dbcfdde1f577eb07/nixos/modules/services/continuous-integration/gocd-agent/default.nix#L139)):_

> ``` Nix
>         ${pkgs.jre}/bin/java -Dcruise.console.publish.interval=10 \
>                               -Xms128m \
>                               -Xmx256m \
> ```
These two options would be nice to have tunables for.

---

_[nixos/modules/services/continuous-integration/gocd-server/default.nix, line 146 [r1]](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-KMyM4U9D7wWMZmA0VXC:-KMyM4UAg9baDASNGiS-:-1533274424) ([raw file](https://github.com/nixos/nixpkgs/blob/606ad55929bad3beada87e28dbcfdde1f577eb07/nixos/modules/services/continuous-integration/gocd-server/default.nix#L146)):_

> ``` Nix
>         ${pkgs.jre}/bin/java -server \
>                               -Xms512m \
>                               -Xmx1024m \
> ```
These memory settings should probably be tunable, too.

---

_[nixos/modules/services/continuous-integration/gocd-server/default.nix, line 154 [r1]](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-KMyMVeXtKqr1k-_HBu_:-KMyMVeXtKqr1k-_HBua:1906648772) ([raw file](https://github.com/nixos/nixpkgs/blob/606ad55929bad3beada87e28dbcfdde1f577eb07/nixos/modules/services/continuous-integration/gocd-server/default.nix#L154)):_

> ``` Nix
>                               -Duser.country=US \
>                               -Dcruise.config.dir=${pkgs.gocd-server}/conf \
>                               -Dcruise.config.file=${pkgs.gocd-server}/conf/cruise-config.xml \
> ```
With this option setup like that, does that make it impossible for  Go.CD to update its config?

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-:-KMyJ4aMaAuqyRcYmlsZ:974669761)_
