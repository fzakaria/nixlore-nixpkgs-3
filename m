From: "bakape" <bakape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydron: init at 2018-07-11
Date: Tue, 17 Jul 2018 17:17:11 +0000
Message-ID: <43308.c405658943@nixpkgs.nixlore.dev>
In-Reply-To: <43308@nixpkgs.nixlore.dev>
References: <43308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43308#issuecomment-405658943
X-GitHub-Login: bakape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil 
>addTags and removeTags seem to be tag white and blacklist, which seems to be needed because setting fetchTags = true will override your local db with the fetched one?

No, addTags and removeTags only affects user-specified tags. Hydron maintains a separate set of tags depending on who set them (user, Gelbooru, Hydrus, etc.). fetch_tags only affects gelbooru-sourced tags. All tags are intersected on data request. Only the tag source can modify tags set by it. 

>import

That's a one time copy-based CLI commnad. It copies the matched file(s) to an internal database on request and populates metadata for them. 

@Chiiruno 
>fetching tags should be done after every (re)import.

It really should not. You should import with the -f flag. Import + fetch_tags only makes sense on the initial import, which tends to be very large.
