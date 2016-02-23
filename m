From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular now extremely slow at rendering EPUB documents
Date: Tue, 23 Feb 2016 11:45:19 +0000
Message-ID: <9644.c187667826@nixpkgs.nixlore.dev>
In-Reply-To: <9644@nixpkgs.nixlore.dev>
References: <9644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9644#issuecomment-187667826
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus, shutting down the network does not make Okular fster. May be there are some different bugs? Just checked: Okular opens spacians.epub in 20+ seconds with and without network, calibre viewer do the same thing in about 3 or less seconds.
Strace shows that Okular freezes  after:
libepub (II):   adding nav point item->navPoint-81 ch80.xhtml (d:1,p:81)
libepub (II):   finished parsing nav map
libepub (II):   finished parsing toc
libepub (II):   found item cover
libepub (II):   found item title_page
libepub (II):   found item ch1
…
libepub (II):   found item ch80
So, all parts of the book parsed and found.
The other thing I`ve noticed, Calibre viewer does not show a cover and starts almost instantly. And Okular shows cover, but starts slow…
Do not know if this information useful or not.
