From: "alxthm" <alxthm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use the docker daemon
Date: Sat, 06 Apr 2024 18:36:55 +0000
Message-ID: <47201.c2041162985@nixpkgs.nixlore.dev>
In-Reply-To: <47201@nixpkgs.nixlore.dev>
References: <47201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47201#issuecomment-2041162985
X-GitHub-Login: alxthm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to run docker with nixpkgs on macOS by using [colima](https://github.com/abiosoft/colima) for the docker runtime (instead of the one provided by Docker Desktop). It is available in nixpkgs:

```
$ nix shell nixpkgs#colima nixpkgs#docker
$ colima start
INFO[0000] starting colima
INFO[0000] runtime: docker
INFO[0000] creating and starting ...                     context=vm
> 405.01 MiB / 405.01 MiB (100.00%) 30.24 MiB/stime="2024-04-06T20:12:31+02:00" level=info msg="Downloaded the image from \"https://github.com/abiosoft/colima-core/releases/download/v0.6.8-2/ubuntu-23.10-minimal-cloudimg-arm64.qcow2\""
INFO[0177] provisioning ...                              context=docker
INFO[0177] starting ...                                  context=docker
INFO[0177] done
$ docker ps
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
```
