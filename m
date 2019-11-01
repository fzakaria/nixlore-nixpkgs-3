From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/ceph: Rename old ceph test and add new multi-node test
Date: Fri, 01 Nov 2019 20:12:53 +0000
Message-ID: <72094.c548934552@nixpkgs.nixlore.dev>
In-Reply-To: <72094@nixpkgs.nixlore.dev>
References: <72094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72094#issuecomment-548934552
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! Can we add some bluestore OSDs in the test too?

As @srhb points out, bluestore OSDs isn't supported by the module yet, therefor there isn't any point to add a test with them, yet. The reason is that we need to figure out a way to handle the activation needed for bluestore OSDs (which we don't need with filestore due to them being regular mounts) in the module first.
