From: "aroneiermann" <aroneiermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] elk: 7.x -> 8.19.25 (elasticsearch, logstash, beats); drop journalbeat
Date: Wed, 16 Dec 2026 14:11:30 +0000
Message-ID: <525946.r6372858764@nixpkgs.nixlore.dev>
In-Reply-To: <525946@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946#pullrequestreview-6372858764
X-GitHub-Login: aroneiermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216141130.gMzJe5_jvte9g_CKa98xQvPFBVMfYascNXHdGGbNnXU@z>

Approved.

Tested the elasticsearch package together with zammad from nixpkgs-unstable 76e5f03029dfcfad3daca73b0818d87b838c54f1
The title of the PR is wrong; we are now at version `8.19.25`.

aarch64-darwin:
```
$ elasticsearch --version
Version: 8.19.25, Build: tar/104cb8651ae63460f8147c582dcdbf5c38451712/2026-11-05T11:37:05.670595677Z, JVM: 25.0.5.1

$ logstash --version
Using LS_JAVA_HOME defined java: /nix/store/jj2hlp9nsxivb15yawkbvb3dfaifcyj4-zulu-ca-jdk-21.0.13.1.
logstash 8.19.25

$ filebeat version
filebeat version 8.19.26 (arm64), libbeat 8.19.26 [unknown built unknown] (FIPS-distribution: false)
```

NixOS:
```
$ elasticsearch --version
Version: 8.19.25, Build: tar/104cb8651ae63460f8147c582dcdbf5c38451712/2026-11-05T11:37:05.670595677Z, JVM: 25.0.5.1

$ logstash --version
Using LS_JAVA_HOME defined java: /nix/store/aqc1liqwxsfvacrbfaxgsqjk9bjlyfgh-openjdk-headless-21.0.13.1+2.
logstash 8.19.25

$ filebeat version
filebeat version 8.19.26 (amd64), libbeat 8.19.26 [unknown built unknown] (FIPS-distribution: false)
```

The PR needs to be rebased.

I only tested the zammad package.

Thanks @KiaraGrouwstra

Reviewed-by: aroneiermann <aroneiermann@users.noreply.github.com>
