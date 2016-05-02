From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Amazon_AMIs_seem_to_expect_=E2=89=A5_20GB_of_EBS_storage?=
Date: Mon, 02 May 2016 01:23:36 +0000
Message-ID: <15148.c216089551@nixpkgs.nixlore.dev>
In-Reply-To: <15148@nixpkgs.nixlore.dev>
References: <15148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15148#issuecomment-216089551
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is the culprit: https://github.com/NixOS/nixpkgs/blob/master/nixos/maintainers/scripts/ec2/create-amis.sh#L168
``` bash
                        extraFlags="-b /dev/sda1=$snapId:20:true:gp2"
```
The doc seems to say that we must specify a size if we want to specify any subsequent arguments:
```
$ ec2-register --help
[…]
           - '[<snapshot-id>][:<size>[:<delete-on-termination>][:<type>[:<iops>]][:encrypted]]': indicates
             that an Amazon EBS volume, created from the specified Amazon EBS
             snapshot, should be exposed at the specified device. The following
             combinations are supported:

              - '<snapshot-id>': the ID of an Amazon EBS snapshot, which must
                be owned by the caller. May be left out if a <size> is
                specified, creating an empty Amazon EBS volume of the specified
                size.

              - '<size>': the size (GiBs) of the Amazon EBS volume to be
                created. If a snapshot was specified, this may not be smaller
                than the size of the snapshot itself.

              - '<delete-on-termination>': indicates whether the Amazon EBS
                volume should be deleted on instance termination. If not
                specified, this will default to 'true' and the volume will be
                deleted.

              - '<type>': specifies the volume type. This can be either
                'gp2', 'io1' or 'standard'. Defaults to standard.

              - '<iops>': The requested number of I/O operations per
                second that the volume can support. Only valid for io1
                volumes.

              - 'encrypted': Indicates that the volume should be encrypted.
```
