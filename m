From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker doesn't use apparmor when enabled
Date: Fri, 20 Jul 2018 13:21:10 +0000
Message-ID: <22953.c406598785@nixpkgs.nixlore.dev>
In-Reply-To: <22953@nixpkgs.nixlore.dev>
References: <22953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22953#issuecomment-406598785
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shoudldn't be necessary to create the `docker-default` profile as docker will do this if everything is setup correctly. However for some reason it doesn't work right now.

In fact I think apparmor is not working at all right now in Docker on NixOS.

1. Even if I create a `docker-default` profile it doesn't get enforced by docker.2
2. If I run docker with a non existing apparmor profile I don't get an error:
```
docker run --rm -it --security-opt apparmor=not-existing debian bash
```

Running the same on Ubuntu gives the following error:
```
docker: Error response from daemon: oci runtime error: container_linux.go:247: starting container process caused "process_linux.go:359: container init caused \"apparmor failed to apply profile: no such file or directory\"".
```
