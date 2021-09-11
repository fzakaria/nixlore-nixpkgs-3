From: "micaplush" <micaplush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker doesn't use apparmor when enabled
Date: Sat, 11 Sep 2021 23:38:11 +0000
Message-ID: <22953.c917502580@nixpkgs.nixlore.dev>
In-Reply-To: <22953@nixpkgs.nixlore.dev>
References: <22953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22953#issuecomment-917502580
X-GitHub-Login: micaplush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this behavior. Here's a small reproducer:

```sh
$ sudo docker run --rm -it -d --name alp alpine sh
[...]
$ # Should output "docker-default":
$ cat /proc/$(sudo docker inspect alp -f "{{.State.Pid}}")/attr/apparmor/current
unconfined
```

Running `aa-status` shows that the "docker-default" profile is not loaded but the same also happens with already loaded AppArmor profiles.

```sh
$ # "myprofile" is an existing AppArmor profile.
$ sudo docker run --rm -it -d --name alp --security-opt apparmor=myprofile alpine sh
[...]
$ # Should output "myprofile":
$ cat /proc/$(sudo docker inspect alp -f "{{.State.Pid}}")/attr/apparmor/current
unconfined
```

Googling around, I've found an [old bug on the Arch bug tracker](https://bugs.archlinux.org/task/61744) that seemed similar, so I've tried building the Docker package with the "apparmor" flag, to no avail. I've uploaded the code in [a gist](https://gist.github.com/T0astBread/a81eb328539bfec7f98ae79021724b84). To be fair, I'm not sure if that changed anything, since `docker info` already mentioned "apparmor" under "Security Options" with the unmodified package from stable.

There's also an [issue in the Docker repositories](https://github.com/docker/for-linux/issues/975) suggesting that Docker silently fails applying AppArmor profiles when it doesn't have access to some AppArmor tooling. So I've tried adding `apparmor_parser` and the AppArmor utils package to the PATH of the Docker service.

```nix
{
  systemd.services.docker.path = [ pkgs.apparmor-bin-utils pkgs.apparmor-parser ];
  systemd.services.docker.postStart = ''
    apparmor_parser --help
    aa-status
  '';
}
```
The post-start script verifies that the parser and custom profiles are available but the output of the reproducers remains unchanged (regardless if I use the default package or my fork with the "apparmor" flag).

As a workaround it appears you can run `aa-exec` inside the container (somewhat surprisingly profiles from the outside are just available and work). However, that's a bit clunky since it requires AppArmor tools in every container. Plus, if you're also into seccomp, you might have to allow a few more syscalls (though I haven't tested that).

In any case, it would be extremely helpful if someone had an idea what the problem could be. AppArmor in Docker seems to work on other distributions so I suspect it's either a problem in the build setup for the Docker package or related to some intrinsic property of Nix.
