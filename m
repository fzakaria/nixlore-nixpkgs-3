From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] singularity-tools: create required bind points
Date: Sun, 05 Aug 2018 22:57:27 +0000
Message-ID: <44075.c410554605@nixpkgs.nixlore.dev>
In-Reply-To: <44075@nixpkgs.nixlore.dev>
References: <44075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44075#issuecomment-410554605
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, see this [https://gist.github.com/jbedo/c32f6bb93470dc849e4d723c5cda7118](gist). Then try dropping into a shell using singularity after building: 

```
# sudo singularity shell result
WARNING: Non existent bind point (file) in container: '/etc/localtime'
WARNING: Non existent bind point (file) in container: '/etc/hosts'
ERROR  : Base home directory does not exist within the container: /root
ABORT  : Retval = 255
```
BTW, is there any way to tag this code with me as the maintainer? Since I wrote it and am maintaining it, would be nice to do so for clarity.
