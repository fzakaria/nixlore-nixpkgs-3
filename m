From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request to package dvc
Date: Thu, 17 Jan 2019 07:24:14 +0000
Message-ID: <49438.c455068615@nixpkgs.nixlore.dev>
In-Reply-To: <49438@nixpkgs.nixlore.dev>
References: <49438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49438#issuecomment-455068615
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extra dependencies:

```
# Extra dependencies for remote integrations
gs = [
    "google-cloud-storage==1.13.0",
]
s3 = [
    "boto3==1.7.4",
]
azure = [
    "azure-storage-blob==1.3.0"
]
ssh = [
    "paramiko>=2.4.1",
]
all_remotes = gs + s3 + azure + ssh
```

These will need to be packaged as optional dependencies and provided as a separate alias. Something like `dvc` and `dvcWithAllRemotes` or something like that. What are some good suggestions for names? @c0bw3b?

The `google-cloud-storage` and `azure-storage-blob` don't appear to be packaged.
