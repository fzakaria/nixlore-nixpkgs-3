From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sun, 19 Apr 2020 23:39:00 +0000
Message-ID: <82920.c616244755@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-616244755
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed:
* replace `phases` with `dontBuild = true` in jitsi-meet derivation
* rename passthru.tests test from `jitsi-meet` to `single-host-smoke-test`
* in module, add `mkDefault` to nginx locations serving config files
* rebase to master to fix conflict

---

@ArdaXi TBH I haven't looked into what's needed for setting up Octo (cascading videobridges) yet. Also not sure what would a reasonable configuration interface for what you propose look like. For now it's probably best to create config.js manually and then configure nginx to serve it instead of the generated one:
```
services.nginx.virtualHosts.${hostName}.locations."=/config.js".alias = yourConfig;
```
Added mkDefault there so you shouldn't need mkForce.
