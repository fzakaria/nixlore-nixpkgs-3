From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] BuildRustCrate: Fixing compilation issue on Darwin
Date: Tue, 28 Jan 2020 22:26:43 +0000
Message-ID: <74664.c579491978@nixpkgs.nixlore.dev>
In-Reply-To: <74664@nixpkgs.nixlore.dev>
References: <74664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74664#issuecomment-579491978
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, I don't really know! The `.rmeta` was added in an attempt to mimic more closely what cargo does now (as opposed to what it was doing when carnix was started). The rmetas are supposed to speed up compilation, although I have no data about this, but might be a good idea to do in the future anyway.
> 
> I introduced them before I found out about `dontStrip`. I haven't been using Carnix too much recently, I could maybe try to benchmark it (and possibly split this PR).

My understanding is that those files are useful for cargo when buildings dependencies in parallel. Since we have them properly isolated and the processes do not know anything about each other we probably shouldn't take that route.
