From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guardian-agent: init at 0.7.2-beta
Date: Sat, 06 Jul 2019 23:09:07 +0000
Message-ID: <63898.rc300844530@nixpkgs.nixlore.dev>
In-Reply-To: <63898.patch.a02449824e55@nixpkgs.nixlore.dev>
References: <63898@nixpkgs.nixlore.dev> <63898.patch.a02449824e55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63898#discussion_r300844530
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/guardian-agent/default.nix b/pkgs/tools/networking/guardian-agent/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [ openssh autossh x11_ssh_askpass ];
> +
> +  modSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
> +
> +  postInstall = ''
> +    mkdir -p $bin/bin $out/share/doc/${pname}
> +    cp -v ./go/src/github.com/StanfordSNR/guardian-agent/scripts/* $bin/bin/
> +    cp -vr ./go/src/github.com/StanfordSNR/guardian-agent/* $out/share/doc/guardian-agent

This is catching a lot more than we want

Files
```
❯ tree result
result
├── nix-support
│   └── propagated-build-inputs
└── share
    └── doc
        └── guardian-agent
            ├── agent.go
            ├── animation.gif
            ├── AUTHORS
            ├── cmd
            │   ├── sga-guard-bin
            │   │   └── sga-guard-bin.go
            │   ├── sga-ssh
            │   │   └── sga-ssh.go
            │   └── sga-stub
            │       └── sga-stub.go
            ├── common.go
            ├── delegated_client.go
            ├── doc
            │   ├── AfterHandoff.png
            │   ├── AfterHandoff.xml
            │   ├── agent-stack2.png
            │   ├── badflow2.png
            │   ├── bad flow.vsdm
            │   ├── Connectivity.png
            │   ├── design.md
            │   ├── good flow.vsdm
            │   ├── good flow with lines.vsdm
            │   ├── SSHLevel.png
            │   ├── SSHLevel.xml
            │   └── Untitled Diagram.xml
            ├── LICENSE
            ├── policy.go
            ├── README.md
            ├── release
            │   └── makefile
            ├── scope.go
            ├── scripts
            │   ├── sga-env.sh
            │   └── sga-guard
            ├── socket.go
            ├── socket_windows.go
            ├── sshfwd.go
            ├── store.go
            ├── ui.go
            └── vendor
                └── golang.org
                    └── x
                        └── crypto

15 directories, 33 files
```
I think that the following files/directories would be appropriate there
* AUTHORS
* doc/
* LICENSE
* README.md
