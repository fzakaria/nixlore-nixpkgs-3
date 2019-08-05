From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Mon, 05 Aug 2019 07:55:29 +0000
Message-ID: <65802.c518127645@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-518127645
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same.  I'm not aware of changing any defaults (except for running a 5.1 kernel).  But the global `CommitLimit` in `/proc/meminfo` only shows 50G, which doesn't seem too unlimited, given 32G physical RAM.  I saw the cgroup has a halved limit (16G), so I'd _expect_ it's commit limit to be about 25G (i.e. about 1.5G per thread), but I don't know.
