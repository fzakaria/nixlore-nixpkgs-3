From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpfpm service: one service per pool for isolation
Date: Fri, 27 Jan 2017 16:19:08 +0000
Message-ID: <22154.c275705480@nixpkgs.nixlore.dev>
In-Reply-To: <22154@nixpkgs.nixlore.dev>
References: <22154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22154#issuecomment-275705480
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I imagine that the reason for not using instantiated services (phpfpm@foo.service) is due to NixOS's rather poor support for that, correct?

Yup.

> It might make sense to stick them all into the same slice: Slice=phpfpm.slice to allow resource allocations for all workers

Great idea! :+1: 

> Having a phpfpm.target that pulls in all the units and then have multi-user.target pull in phpfpm.target makes it a lot easier to stop/start all at one go

Yeah, also great idea. :+1:

I will implement both suggestions before merging this. Thanks!
