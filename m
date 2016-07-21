From: "swarren83" <swarren83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocd service: init at 16.5.0
Date: Thu, 21 Jul 2016 20:16:11 +0000
Message-ID: <16273.c234370409@nixpkgs.nixlore.dev>
In-Reply-To: <16273@nixpkgs.nixlore.dev>
References: <16273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16273#issuecomment-234370409
X-GitHub-Login: swarren83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_[nixos/modules/services/continuous-integration/gocd-server/default.nix, line 154 [r1]](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-KMyMVeXtKqr1k-_HBu_:-KNE5006jO4vCmdOqMrh:1411854983) ([raw file](https://github.com/nixos/nixpkgs/blob/606ad55929bad3beada87e28dbcfdde1f577eb07/nixos/modules/services/continuous-integration/gocd-server/default.nix#L154)):_

*Previously, grahamc (Graham Christensen) wrote…*
> Yeah, so when I try and run it locally, I get numerous problems starting up.
>
> From the server:
>
> ```
> Jul 21 19:11:49 nixos systemd[1]: Started GoCD Server.
> Jul 21 19:11:50 nixos gocd-server-start[14682]: Error trying to validate file agent-bootstrapper.jar: java.io.FileNotFoundException: /agent-bootstrapper.jar (Permission denied)
> Jul 21 19:11:50 nixos gocd-server-start[14682]: Error trying to validate file agent.jar: java.io.FileNotFoundException: /agent.jar (Permission denied)
> Jul 21 19:11:50 nixos gocd-server-start[14682]: Error trying to validate file agent-launcher.jar: java.io.FileNotFoundException: /agent-launcher.jar (Permission denied)
> Jul 21 19:11:50 nixos gocd-server-start[14682]: Error trying to validate file cruise.war: java.io.FileNotFoundException: /cruise.war (Permission denied)
> Jul 21 19:11:50 nixos gocd-server-start[14682]: Error trying to validate file historical_jars/h2-1.2.127.jar: java.io.FileNotFoundException: /historical_jars/h2-1.2.127.jar (No such file or directory)
> Jul 21 19:11:50 nixos gocd-server-start[14682]: Error trying to validate file cruise-config.xml: java.io.FileNotFoundException: /nix/store/cl2cwjmd9nw847zx9sig050c1iqgrfsx-gocd-server-16.5.0-3305/conf/cruise-config.xml (No such file or directory)
> Jul 21 19:11:50 nixos gocd-server-start[14682]: Error trying to validate file config.properties: java.io.FileNotFoundException: /nix/store/cl2cwjmd9nw847zx9sig050c1iqgrfsx-gocd-server-16.5.0-3305/conf/config.properties (No such file or directory)
> Jul 21 19:11:50 nixos gocd-server-start[14682]: Error trying to validate file cruise-config.xsd: java.io.FileNotFoundException: /nix/store/cl2cwjmd9nw847zx9sig050c1iqgrfsx-gocd-server-16.5.0-3305/conf/cruise-config.xsd (No such file or directory)
> Jul 21 19:11:50 nixos gocd-server-start[14682]: Error trying to validate file jetty.xml: java.io.FileNotFoundException: /nix/store/cl2cwjmd9nw847zx9sig050c1iqgrfsx-gocd-server-16.5.0-3305/conf/jetty.xml (No such file or directory)
> Jul 21 19:11:50 nixos gocd-server-start[14682]: Error trying to validate file go_update_server.pub: java.io.FileNotFoundException: /nix/store/cl2cwjmd9nw847zx9sig050c1iqgrfsx-gocd-server-16.5.0-3305/conf/go_update_server.pub (No such file or directory)
> Jul 21 19:11:50 nixos gocd-server-start[14682]: /db/h2deltas/2_create_indexes.sql (No such file or directory)
> Jul 21 19:11:50 nixos gocd-server-start[14682]: /db/h2db/cruise.h2.db (No such file or directory)
> Jul 21 19:11:50 nixos gocd-server-start[14682]: Error trying to validate file log4j.properties: java.io.FileNotFoundException: /nix/store/cl2cwjmd9nw847zx9sig050c1iqgrfsx-gocd-server-16.5.0-3305/conf/log4j.properties (No such file or directory)
> Jul 21 19:12:36 nixos systemd[1]: Started GoCD Server.
> ```
>
> and from the agent:
>
> ```
> Jul 21 19:12:36 nixos systemd[1]: Started GoCD Agent.
> Jul 21 19:12:36 nixos gocd-agent-start[15294]: Error: Could not find or load main class
> Jul 21 19:12:36 nixos systemd[1]: gocd-agent.service: Main process exited, code=exited, status=1/FAILURE
> Jul 21 19:12:36 nixos systemd[1]: gocd-agent.service: Unit entered failed state.
> Jul 21 19:12:36 nixos systemd[1]: gocd-agent.service: Failed with result 'exit-code'.
> ```
>
>
> I am working on testing this locally against my custom nixpkgs.  Once I have a fix, I will update my commit.

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/16273)_
