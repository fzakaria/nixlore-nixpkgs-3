From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Sat, 03 Aug 2019 20:41:27 +0000
Message-ID: <65802.c517953288@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-517953288
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I think issues with java running out of memory are pretty common, since java allocates a fixed amount of memory for its VM at startup and then cannot extend it at runtime.

I dug up [this](https://groups.google.com/forum/#!topic/sage-devel/oOx2B5QsFdk) post to the upstream mailing list, so we're probably not the first to see this. It wasn't resolved though and there is no additional useful info.

Its a weird error. Every call to jmol should have its own memory allocated, so I don't know how that could have to do with parallelism. Or maybe the issue is exactly that: every call to jmol needs 512MB (the size sage sets) up front, so if you somehow get 32 of them in close succession it can't reserve enough space. I'm hazy about how exactly that works too.

Anyway I've pushed another commit that doubles the space allocated to the java heap. Either that should fix it or make it worse, depending on which hypothesis is true. Can you test?
