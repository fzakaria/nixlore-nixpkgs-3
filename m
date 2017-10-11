From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Wed, 11 Oct 2017 22:56:34 +0000
Message-ID: <30289.c335972104@nixpkgs.nixlore.dev>
In-Reply-To: <30289@nixpkgs.nixlore.dev>
References: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289#issuecomment-335972104
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus: Current version of the VM test (this time as a gist so we don't need to post multiple iterations of it here): https://gist.github.com/aszlig/0c845fa29645866d5f879feac3f9d194

Unfortunately, `docker service create` still has issues even with the image ID (decluttered and without timestamps):

```
[warning] Error getting v2 registry: Get https://registry-1.docker.io/v2/: dial tcp: lookup registry-1.docker.io: connection timed out
[info] Attempting next endpoint for pull after error: Get https://registry-1.docker.io/v2/: dial tcp: lookup registry-1.docker.io: connection timed out
[error] pulling image failed: Get https://registry-1.docker.io/v2/: dial tcp: lookup registry-1.docker.io: connection timed out
[error] fatal task error: No such image: 046c07b70859:latest
[warning] failed to retrieve docker-runc version: unknown output format: runc version 1.0.0-rc4+dev
          spec: 1.0.0
[warning] Error getting v2 registry: Get https://registry-1.docker.io/v2/: net/http: request canceled while waiting for connection (Client.Timeout exceeded while awaiting headers)
[info] Attempting next endpoint for pull after error: Get https://registry-1.docker.io/v2/: net/http: request canceled while waiting for connection (Client.Timeout exceeded while awaiting headers)
[error] pulling image failed: Get https://registry-1.docker.io/v2/: net/http: request canceled while waiting for connection (Client.Timeout exceeded while awaiting headers)
[error] fatal task error: No such image: 046c07b70859:latest
[warning] Error getting v2 registry: Get https://registry-1.docker.io/v2/: dial tcp: lookup registry-1.docker.io: connection timed out
[info] Attempting next endpoint for pull after error: Get https://registry-1.docker.io/v2/: dial tcp: lookup registry-1.docker.io: connection timed out
[error] pulling image failed: Get https://registry-1.docker.io/v2/: dial tcp: lookup registry-1.docker.io: connection timed out
[error] fatal task error: No such image: 046c07b70859:latest
[warning] failed to retrieve docker-runc version: unknown output format: runc version 1.0.0-rc4+dev
```

The main point here is that it says `No such image: 046c07b70859:latest`, but that's exactly the image ID which is reported by `docker images`. I've also tried to use other variants like `rabbitmq@sha256:bcdfca2f591e9d8e88d4002305b480b036e4b9a1ab26b517e853446f2d20b815` or just `rabbitmq` to no extent.
