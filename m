From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [steam] Steam Remote Play Together no longer works; libtier0_s.so missing
Date: Fri, 30 Apr 2021 18:27:12 +0000
Message-ID: <86257.c830280548@nixpkgs.nixlore.dev>
In-Reply-To: <86257@nixpkgs.nixlore.dev>
References: <86257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86257#issuecomment-830280548
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual problem was a lot sillier: our Steam runtime version is out of date by 3.5 months. What made debugging this much more difficult was the fact that Steam downloads a copy of it as well, which is what I *thought* it was loading in— that copy did have the necessary symbols, etc.
