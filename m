From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm-backend: 4.9.1 -> 5.12
Date: Mon, 30 Oct 2017 21:14:56 +0000
Message-ID: <30969.c340586634@nixpkgs.nixlore.dev>
In-Reply-To: <30969@nixpkgs.nixlore.dev>
References: <30969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30969#issuecomment-340586634
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does indeed seem to work for me in both MLH and CH modes. The only ergonomic nastiness now is due to the removal of the "default profile" patch, now the only quick way of running the `osrm-extract` is something like:

```
$ osrm-extract -p $(dirname $(which osrm-extract))/../share/osrm-backend/profiles/car.lua berlin-latest.osm.pbf
```

how do other packages which install auxiliary files that need to be referenced cope with this?
