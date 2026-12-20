From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_7.migraphx: namespace TensorFlow protobuf descriptors
Date: Sun, 20 Dec 2026 12:04:41 +0000
Message-ID: <604847.c7886357245@nixpkgs.nixlore.dev>
In-Reply-To: <604847@nixpkgs.nixlore.dev>
References: <604847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604847#issuecomment-7886357245
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a comment on the upstream bug report:

> By the way, this only happens when MIGraphX is built against a shared `libprotobuf`, as in distributions or in our application. The reference build in `requirements.txt` uses a static protobuf, and `libmigraphx_tf` is linked with `--exclude-libs,ALL`, so it gets its own private descriptor pool, which is probably why it did not show up in your CI.

That sounds like a less invasive fix would be to link protobuf statically. Maybe something like this already works:
```nix
  protobuf' = protobuf.override { enableShared = false; };
```

cc @anund for rocm 10
