From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Tue, 06 Aug 2019 09:23:33 +0000
Message-ID: <65802.c518588009@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-518588009
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm only speculating, and it also seems to happen with ruby or the occasional native app, but I think Java may be especially bad because so much stuff is CPU core based: common thread pool, compiler threads, GC and if they all get their own arena it's probably too much.
Why it survives 96 cores is a mystery to me though, but maybe there's just not enough classes to compile and stuff to do to actually have enough threads?
