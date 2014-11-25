From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create a networking.proxy option
Date: Tue, 25 Nov 2014 20:14:24 +0000
Message-ID: <5058.c64463479@nixpkgs.nixlore.dev>
In-Reply-To: <5058@nixpkgs.nixlore.dev>
References: <5058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5058#issuecomment-64463479
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests output:

``` txt
VM build log

Expand all | Collapse all

    starting VDE switch for network 1
    - running the VM test script
        + starting all VMs
        + machine: running command: env | grep -i proxy
        + machine: running command: su - alice -c 'env | grep -i proxy'
        + machine: must fail: env | grep -i proxy
        + machine: must fail: su - alice -c 'env | grep -i proxy'
        + machine2: running command: env | grep -i proxy
        + machine2: running command: su - alice -c 'env | grep -i proxy'
        + machine2: must succeed: env | grep -i proxy
        + machine2: must succeed: su - alice -c 'env | grep -i proxy'
        + machine3: running command: env | grep -i proxy
        + machine3: running command: su - alice -c 'env | grep -i proxy'
        + machine3: must succeed: env | grep -i http_proxy | grep 123
        + machine3: must succeed: env | grep -i https_proxy | grep 456
        + machine3: must succeed: env | grep -i rsync_proxy | grep 789
        + machine3: must succeed: env | grep -i ftp_proxy | grep 101112
        + machine3: must succeed: env | grep -i no_proxy | grep 131415
        + machine3: must succeed: su - alice -c 'env | grep -i http_proxy | grep 123'
        + machine3: must succeed: su - alice -c 'env | grep -i https_proxy | grep 456'
        + machine3: must succeed: su - alice -c 'env | grep -i rsync_proxy | grep 789'
        + machine3: must succeed: su - alice -c 'env | grep -i ftp_proxy | grep 101112'
        + machine3: must succeed: su - alice -c 'env | grep -i no_proxy | grep 131415'
        + machine4: running command: env | grep -i proxy
        + machine4: running command: su - alice -c 'env | grep -i proxy'
        + machine4: must succeed: env | grep -i http_proxy | grep 000
        + machine4: must succeed: env | grep -i https_proxy | grep 000
        + machine4: must succeed: env | grep -i rsync_proxy | grep 123
        + machine4: must succeed: env | grep -i ftp_proxy | grep 000
        + machine4: must succeed: env | grep -i no_proxy | grep 131415
        + machine4: must succeed: su - alice -c 'env | grep -i http_proxy | grep 000'
        + machine4: must succeed: su - alice -c 'env | grep -i https_proxy | grep 000'
        + machine4: must succeed: su - alice -c 'env | grep -i rsync_proxy | grep 123'
        + machine4: must succeed: su - alice -c 'env | grep -i ftp_proxy | grep 000'
        + machine4: must succeed: su - alice -c 'env | grep -i no_proxy | grep 131415'
    + collecting coverage data
    + syncing
    + cleaning up

```
