From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.28.2 -> 1.0.1
Date: Wed, 12 Oct 2016 08:48:26 +0000
Message-ID: <19064.c253155405@nixpkgs.nixlore.dev>
In-Reply-To: <19064@nixpkgs.nixlore.dev>
References: <19064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19064#issuecomment-253155405
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a lot of things to do here.
New mesos containerizer needs its own dependencies that I'm trying to track now.
I've encountered problems with sandbox permissions when I set marathon user other than `root`.
Mesos fetcher needs `gzip` in PATH to unpack `uris`.
Furthermore, we should to rename `mesos-slave` service to `mesos-agent` to follow changes in 1.0.
