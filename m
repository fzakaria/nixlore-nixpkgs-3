From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Labels for dockerTools
Date: Mon, 04 May 2020 21:14:00 +0000
Message-ID: <20852.c623709258@nixpkgs.nixlore.dev>
In-Reply-To: <20852@nixpkgs.nixlore.dev>
References: <20852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20852#issuecomment-623709258
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek labels are working and I was able to leverage this successfully with `pkgs.dockerTools.buildImage` as @datakurre mentioned. See this [nix expression](https://github.com/Nebulaworks/nix-garage/blob/a9203de2cfdb83ebb9b6b0b5c53627efe70b6dd8/imgs/awsutils/default.nix#L22-L26 ) for context.

Resulted in:
```
$ skopeo inspect docker://docker.io/nebulaworks/awsutils:dz783iaashdby6phqf9pcydxsw1bbjq0                 
{
    "Name": "docker.io/nebulaworks/awsutils",
    "Digest": "sha256:4df34c1e6ab561b3aa6f0c250122ce121ff18e6803d72733f041978b87979df4",                                       
    "RepoTags": [
        "dz783iaashdby6phqf9pcydxsw1bbjq0"
    ],
    "Created": "1970-01-01T00:00:01Z",
    "DockerVersion": "",
    "Labels": {
        "com.nebulaworks.packages": "awscli:1.17.13,bash:4.4,coreutils:8.31,curl:7.68.0,jq:1.6",                               
        "org.opencontainers.image.authors": "Nebulaworks Inc.",
        "org.opencontainers.image.source": "https://github.com/Nebulaworks/nix-garage"                                         
    },
    "Architecture": "amd64",
    "Os": "linux",
    "Layers": [
        "sha256:6f29a11d541b258cbfb4956ccc442ac0ecf8a6c052f10d1ed0d6d6078ae30f2a"                                              
    ]
}
```
