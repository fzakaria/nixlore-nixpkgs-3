From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goPackages.inflect: add rev to package name
Date: Tue, 29 Dec 2015 04:48:31 +0000
Message-ID: <12002.c167718484@nixpkgs.nixlore.dev>
In-Reply-To: <12002@nixpkgs.nixlore.dev>
References: <12002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12002#issuecomment-167718484
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the difference is in a `.hg_archival.txt`:

```
repo: 384c8ec3ade621d8deb0126f2b0762b60f930435
node: 8961c3750a47b8c0b3e118d52513b97adf85a7e8
branch: default
latesttag: go.r60
latesttagdistance: 12
changessincelatesttag: 12
```

```
repo: 384c8ec3ade621d8deb0126f2b0762b60f930435
node: 8961c3750a47b8c0b3e118d52513b97adf85a7e8
branch: default
latesttag: go.r60
latesttagdistance: 12
```

Looks like something that needs to be stripped out before `buildFromBitBucket` computes its hash.
