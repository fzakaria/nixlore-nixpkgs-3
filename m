From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgcc: Init at 7.3.0
Date: Wed, 25 Jul 2018 00:56:26 +0000
Message-ID: <44069.c407598363@nixpkgs.nixlore.dev>
In-Reply-To: <44069@nixpkgs.nixlore.dev>
References: <44069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44069#issuecomment-407598363
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did something similar in  #40637, the primary motivation was to build gcc+winpthreads to support c++11 threading features.  That however turned out to produce libraries that behaved subtly different from those built with the msvc. As such I did not persue that further. 

Building with libwpthreads requries building gcc (no libs), then winpthreads with that gcc, and finally the rest of the libs to package it all together. So this migth just work out right with this appraoch.
