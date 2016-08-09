From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocd-agent: 16.5.0-3309 -> 16.6.0-3590
Date: Tue, 09 Aug 2016 13:27:15 +0000
Message-ID: <17311.c238552191@nixpkgs.nixlore.dev>
In-Reply-To: <17311@nixpkgs.nixlore.dev>
References: <17311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17311#issuecomment-238552191
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<time-travel 13 days back in time>
I get this notice in the agent test:
```
Use of uninitialized value $4 in concatenation (.) or string at (eval 14) line 5, <__ANONIO__> line 606.
```
and then:
```gocd_agent# [  136.061967] gocd-agent-start[823]: 121006 [main] INFO com.thoughtworks.go.agent.AgentProcessParentImpl  - Launching Agent with command: /nix/store/hn2szsfd4n5gdfqly9rg0gsj41cmqp40-openjdk-8u102b04-jre/lib/openjdk/jre/bin/java -Xms128m -Xmx256m -Djava.io.tmpdir=/tmp -Dcruise.console.publish.interval=10 -Djava.security.egd=file:/dev/./urandom -Dagent.launcher.version=Unknown -Dagent.plugins.md5=d1a8e4434cbf9868d96efe98147f1c47 -Dagent.binary.md5=M7VLVRjsxWOPUY6+DhkuBw== -Dagent.launcher.md5=dXwGRFnX3o1pgkQggCM/dA== -jar agent.jar https://127.0.0.1:8154/go/

```
at the end, and from there the test never exits.
```
