From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linking errors on `staging-next`, missing flags
Date: Sun, 06 Jan 2019 10:39:50 +0000
Message-ID: <53001.c451731575@nixpkgs.nixlore.dev>
In-Reply-To: <53001@nixpkgs.nixlore.dev>
References: <53001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53001#issuecomment-451731575
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you mentioned on the linked PR I'm also unsure what would be the impact on Darwin as I don't really have  any means of testing on that platform. I believe that out of the touched expressions / attributes only the following evaluate on Darwin:

- qshowdiff
- texmacs
- tangogps
- libmatchbox
- gqview
- gnuradio
- gitAndTools.svn-all-fast-export
- egoboo
- buddy
- avogadro
- a52dec

I did build all of the directly affected packages on `x86_64-linux`, at the time I was testing this based on `staging-next` I couldn't test a build of packages that depend on the expressions touched as IIRC there were other (unrelated) build failures :-(.
