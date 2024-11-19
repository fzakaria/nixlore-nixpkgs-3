From: "noizu" <noizu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: etcd not init etcd.pem with services.kubernetes.roles master
Date: Tue, 19 Nov 2024 07:29:34 +0000
Message-ID: <59364.c2484890628@nixpkgs.nixlore.dev>
In-Reply-To: <59364@nixpkgs.nixlore.dev>
References: <59364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59364#issuecomment-2484890628
X-GitHub-Login: noizu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like there is a permission issue in populating the kubernetes files. Using:

```
users.users.keith.extraGroups = ["docker" "kubernetes"];
```

in my config allows the pem files to be binplaced correctly (two builds required the first to build the second to run with placed pems.)
