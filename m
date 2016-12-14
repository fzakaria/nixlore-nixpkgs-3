From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kubernetes: 1.4.6 -> 1.5.1
Date: Wed, 14 Dec 2016 12:07:34 +0000
Message-ID: <21125.c267018179@nixpkgs.nixlore.dev>
In-Reply-To: <21125@nixpkgs.nixlore.dev>
References: <21125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21125#issuecomment-267018179
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One problem is that the generated docker image is not valid.

I'm getting the following error when the docker daemon starts:
```
[    9.708936] dockerd[1230]: time="2016-12-14T12:01:32.822686391Z" level=info msg="libcontainerd: new containerd process, pid: 1238"
[    9.805169] dockerd[1230]: time="2016-12-14T12:01:32.919309844Z" level=warning msg="devmapper: Usage of loopback devices is strongly discouraged for production use. Please use `--storage-opt dm.thinpooldev` or use `man docker` to refer to dm.thinpooldev section."
[    9.839039] dockerd[1230]: time="2016-12-14T12:01:32.953487093Z" level=warning msg="devmapper: Base device already exists and has filesystem xfs on it. User specified filesystem  will be ignored."
[    9.850956] dockerd[1230]: time="2016-12-14T12:01:32.965431349Z" level=info msg="[graphdriver] using prior storage driver \"devicemapper\""
[    9.917129] dockerd[1230]: time="2016-12-14T12:01:33.030317808Z" level=fatal msg="Error starting daemon: layer does not exist"
```

After deleting `/var/lib/docker`, I can successfully start `docker.service` again. /cc @offlinehacker @domenkozar 

**UPDATE**: This was probably caused by an invalid state in the qcow2 image in `/tmp/vm-state-kubernetes`
