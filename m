From: "bakape" <bakape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydron: init at 2018-07-11
Date: Tue, 17 Jul 2018 19:57:58 +0000
Message-ID: <43308.c405708250@nixpkgs.nixlore.dev>
In-Reply-To: <43308@nixpkgs.nixlore.dev>
References: <43308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43308#issuecomment-405708250
X-GitHub-Login: bakape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Chiiruno 
>Well, that wasn't really my intention. Perhaps daily instead?

Weekly would be more apt. 

>Also why is this a problem if we're using -f?

It's not a problem, if you use -f. -f only fetches for freshly imported files. 

@Infinisil 
Yes, it is. The only difference is that your imports block the limited amount of workers on the HTTP fetch from Gelbooru. This makes importing not only bound to CPU and disk I/O, but also to the Gelbooru JSON API. It could make a huge difference, if you have many thousands of images to import.
