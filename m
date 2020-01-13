From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mycli: Add paramiko as a propagated build input
Date: Mon, 13 Jan 2020 09:11:00 +0000
Message-ID: <77546.c573568559@nixpkgs.nixlore.dev>
In-Reply-To: <77546@nixpkgs.nixlore.dev>
References: <77546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77546#issuecomment-573568559
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But, argument for merging this is that it's an application, so it's not as easy to insert a dependency as it is with a python module. Also, the closure impact is pretty minimal:

```
$ nix path-info -Sh ./results/mycli
/nix/store/dcyldiiw54sw7ilgk1yk77sbrr1rp4fw-mycli-1.20.1	 143.0M
$ nix path-info -Sh ./result
/nix/store/6h4dhkh50v6vj39diz42yk6g2h89q23r-mycli-1.20.1	 140.2M
```
