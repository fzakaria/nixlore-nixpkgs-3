From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Sun, 21 Jun 2020 01:48:28 +0000
Message-ID: <49866.c647067106@nixpkgs.nixlore.dev>
In-Reply-To: <49866@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#issuecomment-647067106
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I can **work around** it by putting `$(toPythonPath $out)/ceph-1.0.0-py3.7.egg` straight onto the `PYTHONPATH`, I'm not sure why that's necessary though, and it's ugly.

WIth that I get a successful

```
2020-06-21T01:47:43.210+0000 7fa9c759ff40  1 mgr[py] Loading python module 'dashboard'
```
