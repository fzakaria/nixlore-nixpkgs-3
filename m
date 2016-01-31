From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make efivarfs read-only by default
Date: Sun, 31 Jan 2016 13:06:27 +0000
Message-ID: <12697.c177496715@nixpkgs.nixlore.dev>
In-Reply-To: <12697@nixpkgs.nixlore.dev>
References: <12697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12697#issuecomment-177496715
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar this is the last time I am jumping in on this thread because of the nature of it and your response is actually a good question.
The variables are there to be changed if you want. Some are important. If they are deleted accidentally because someone thought that logging in as pid 1 and deleting things they do not understand would be fun then a person who does such a thing probably won't stop at deleting efi variables by accident and there is nothing anyone can do for that person. They stand to destroy their entire operating system on their own anyway, if they do not learn the error of their ways.

The reason to hard reset or read the manual for the machine or board is purely to find out if the machine has an efi reset. Not if that reset restores the variables. But it should.
The issue is that some vendors did not provide a reset method. It is just unfortunate for the very small number of people who bought hardware which claimed efi support but did not follow the spec and add a hard reset to their efi implementation.

I was a very early adopter of efi on the desktop (it has existed in servers way before) the machine I built for personal use at the time, I actually deliberately chose an Intel main board to base the system from not only for quality and reliability reasons but because it was one of the first commercially available desktop boards advertising efi.
I read the efi spec at the time. I also worked as a hardware engineer the last seven years.

So I am saying this is a non-issue.
