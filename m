From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libtool on darwin
Date: Sun, 08 Feb 2015 18:54:49 +0000
Message-ID: <6163.c73425175@nixpkgs.nixlore.dev>
In-Reply-To: <6163@nixpkgs.nixlore.dev>
References: <6163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6163#issuecomment-73425175
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's kind of annoying: darwin's cctools (which contains most of the binutils equivalents for darwin) contains its own libtool, but is missing other things you'd find in binutils. This means that you get things like libtool that you didn't ask for, and not other things that you might expect (like c++filt).

I finally got the gnu binutils build working on darwin yesterday so things should improve soon, and I'll mix and match the tools to get something that closely resembles binutils on linux, except with proper darwin tools where applicable. 

My current plan is to try to get as much of pure-darwin upstream as possible (in the next few days), and then fix this issue once it's there. If someone wants to go for it sooner I'm happy to advise.
