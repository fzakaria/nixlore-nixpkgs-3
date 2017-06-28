From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] skopeo: 0.1.18 -> 0.1.22
Date: Wed, 28 Jun 2017 17:16:10 +0000
Message-ID: <26935.c311727461@nixpkgs.nixlore.dev>
In-Reply-To: <26935@nixpkgs.nixlore.dev>
References: <26935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26935#issuecomment-311727461
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this new version, I have to sudo the command, which I never have to do with 0.1.18, is that intended?

```
λ skopeo -version
skopeo version 0.1.18

λ skopeo inspect docker://ubuntu:xenial # Works

λ ./result-bin/bin/skopeo -version
skopeo version 0.1.22

λ ./result-bin/bin/skopeo inspect docker://ubuntu:xenial                   
FATA[0000] open /etc/docker/certs.d/docker.io: permission denied

λ sudo ./result-bin/bin/skopeo inspect docker://ubuntu:xenial # Works
```
