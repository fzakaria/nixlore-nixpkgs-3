From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocd service: init at 16.5.0
Date: Fri, 22 Jul 2016 19:27:41 +0000
Message-ID: <16273.c234634145@nixpkgs.nixlore.dev>
In-Reply-To: <16273@nixpkgs.nixlore.dev>
References: <16273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16273#issuecomment-234634145
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are a number of comments. I think in general the latest round of changes needs a good examination of the indentation. I primarily looked at the server code, but found similar issues in the agent, too.

---

Reviewed 7 of 7 files at r5.
Review status: all files reviewed at latest revision, 9 unresolved discussions.

---

_[nixos/modules/services/continuous-integration/gocd-agent/default.nix, line 53 [r5]](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-KNJ2AzdXP5lM-vX-o15:-KNJ2AzdXP5lM-vX-o16:323387698) ([raw file](https://github.com/nixos/nixpkgs/blob/e7b4a2d26bfa4899acaa2085a4780cc07f03e7f4/nixos/modules/services/continuous-integration/gocd-agent/default.nix#L53)):_

> ``` Nix
>   agent.auto.register.resources=ant,java
>   agent.auto.register.environments=QA,Performance
>   agent.auto.register.hostname=Agent01
> ```
I know I had it this way in the sample I sent, but these lines should be indented 2 spaces, and the blank line at the top removed.

---

_[nixos/modules/services/continuous-integration/gocd-agent/default.nix, line 125 [r5]](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-KNJ2ffm4Hbtpp-bjRNc:-KNJ2ffm4Hbtpp-bjRNd:483129790) ([raw file](https://github.com/nixos/nixpkgs/blob/e7b4a2d26bfa4899acaa2085a4780cc07f03e7f4/nixos/modules/services/continuous-integration/gocd-agent/default.nix#L125)):_

> ``` Nix
>     "-XX:+PrintGCDetails"
>     "-XX:+PrintGC"
>   ];
> ```
These changes from line 84 through to 125 has some indentation issues.

---

_[nixos/modules/services/continuous-integration/gocd-agent/default.nix, line 179 [r5]](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-KNJ3NUXV5L_P941mQv1:-KNJ3NUXV5L_P941mQv2:-926476592) ([raw file](https://github.com/nixos/nixpkgs/blob/e7b4a2d26bfa4899acaa2085a4780cc07f03e7f4/nixos/modules/services/continuous-integration/gocd-agent/default.nix#L179)):_

> ``` Nix
>         AGENT_STARTUP_ARGS = ''${concatStringsSep " "  cfg.startupOptions}'';
>         LOG_DIR = cfg.workDir;
>         LOG_FILE = "${cfg.workDir}/go-agent-start.log";
> ```
Looks like some similar indentation issues, here.

---

_[nixos/modules/services/continuous-integration/gocd-agent/default.nix, line 186 [r5]](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-KNJ3Uj-JOnFSbBrwMvL:-KNJ3Uj-JOnFSbBrwMvM:484281468) ([raw file](https://github.com/nixos/nixpkgs/blob/e7b4a2d26bfa4899acaa2085a4780cc07f03e7f4/nixos/modules/services/continuous-integration/gocd-agent/default.nix#L186)):_

> ``` Nix
> 
>       script = ''
>   MPATH="''${PATH}";
> ```
Indentation in this script, too.

---

_[nixos/tests/gocd-agent.nix, line 16 [r5]](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-KNJ1oeXM_LCU9yPsB3e:-KNJ1oeXM_LCU9yPsB3f:1490493488) ([raw file](https://github.com/nixos/nixpkgs/blob/e7b4a2d26bfa4899acaa2085a4780cc07f03e7f4/nixos/tests/gocd-agent.nix#L16)):_

>  virtualisation.memorySize = 2048;

Same patch here, so Go.CD can start.

---

_[nixos/tests/gocd-agent.nix, line 30 [r5]](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-KNJ1id5wPu9yvZRB482:-KNJ1id5wPu9yvZRB483:-492578723) ([raw file](https://github.com/nixos/nixpkgs/blob/e7b4a2d26bfa4899acaa2085a4780cc07f03e7f4/nixos/tests/gocd-agent.nix#L30)):_

> ``` Nix
>     $gocd_agent->waitForUnit("gocd-server");
>     $gocd_agent->waitForUnit("gocd-agent");
>     $gocd_agent->succeed("curl -s -f localhost:8153/go/api/agents -H 'Accept: application/vnd.go.cd.v2+json'");
> ```
This test doesn't really test that the agent has registered, are you intending it to?

---

_[nixos/tests/gocd-server.nix, line 16 [r5]](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-KNJ1HumCi_SyTwEhh9C:-KNJ1HumCi_SyTwEhh9D:-443116703) ([raw file](https://github.com/nixos/nixpkgs/blob/e7b4a2d26bfa4899acaa2085a4780cc07f03e7f4/nixos/tests/gocd-server.nix#L16)):_

> virtualisation.memorySize = 2048;

Adding this allows go.cd to start in the tests.

---

_[nixos/tests/gocd-server.nix, line 21 [r5]](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-KNJ1i60Y827gx_6_xm3:-KNJ1i60Y827gx_6_xm4:-1911193993) ([raw file](https://github.com/nixos/nixpkgs/blob/e7b4a2d26bfa4899acaa2085a4780cc07f03e7f4/nixos/tests/gocd-server.nix#L21)):_

> waitUntilSucceeds

---

_[nixos/tests/gocd-server.nix, line 23 [r5]](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-KNJ0mbrBoScSn0zjGRz:-KNJ0mbrBoScSn0zjGS-:-358281512) ([raw file](https://github.com/nixos/nixpkgs/blob/e7b4a2d26bfa4899acaa2085a4780cc07f03e7f4/nixos/tests/gocd-server.nix#L23)):_

> succeed

Go.CD takes some time to start, so this succeed runs immediately after starting the unit.  This fails, because gocd is still starting :)

Not sure if the service should not be considered `started` until gocd is actually up or not.

`waitUntilSucceeds` sort of fixes this.

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-:-KNJ3kk_rt98Nyup2y6K:1482116922)_
