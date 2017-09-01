From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Dockerfile, which builds docker with nix package manager
Date: Fri, 01 Sep 2017 02:28:21 +0000
Message-ID: <4642.c326471433@nixpkgs.nixlore.dev>
In-Reply-To: <4642@nixpkgs.nixlore.dev>
References: <4642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4642#issuecomment-326471433
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a very simple Dockerfile, I get an error that seems to indicate `/bin/sh` does not exist.


```
FROM offlinehacker/nixos
COPY *.nix /etc/nixos/
RUN "nixos-rebuild switch --upgrade"
```

```
$ docker build -t nixos:testing0 -f NixOS .                                                                                                                                                                                                                                                                                                                                                                       
Sending build context to Docker daemon  14.34kB
Step 1/3 : FROM offlinehacker/nixos
 ---> 65f8b74f4779
Step 2/3 : COPY *.nix /etc/nixos/
 ---> 4543000ca04b
Removing intermediate container de86ee1dd67c
Step 3/3 : RUN "nixos-rebuild switch --upgrade"
 ---> Running in 671ac3ef975d
container_linux.go:262: starting container process caused "exec: \"/bin/sh\": stat /bin/sh: no such file or directory"
oci runtime error: container_linux.go:262: starting container process caused "exec: \"/bin/sh\": stat /bin/sh: no such file or directory"
```
