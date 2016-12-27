From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 1.0.1 -> 1.1.0
Date: Tue, 27 Dec 2016 04:56:43 +0000
Message-ID: <21416.c269269899@nixpkgs.nixlore.dev>
In-Reply-To: <21416@nixpkgs.nixlore.dev>
References: <21416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21416#issuecomment-269269899
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm I'm getting an error that, from looking through the IRC logs, I see you too were running into:

> mesos-slave[700]: Failed to create a containerizer: Could not create DockerContainerizer: Failed to create docker: Failed to getdocker version: Failed to execute '/nix/store/8gayxk8vg453asxypc1qvmvsbdarybcv-docker-1.12.5/libexec/docker/docker -H unix:///var/run/docker/libcontainerd/docker-containerd.sock --version': terminated with signal Aborted

Interestingly, if I override the docker path in the following ways and I still get the same "Aborted" error:

1. --docker=${pkgs.coreutils}/bin/true
2. --docker=does-not-exist

So it's clearly not a problem invoking `docker` - it would seem that the `subprocess` function is failing at some point inside the child process (i.e. after the call to `clone`) before it ever execs the target program.

I've sprinkled in some LOG statements, and I'll see if I can figure out where precisely it's failing, and then I'll try to step through with gdb.
