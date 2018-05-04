From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 4.8.0 -> 4.9.1
Date: Fri, 04 May 2018 09:25:02 +0000
Message-ID: <39876.c386548390@nixpkgs.nixlore.dev>
In-Reply-To: <39876@nixpkgs.nixlore.dev>
References: <39876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39876#issuecomment-386548390
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had for reasons a symlink in /lib64 for the glibc link loader. That's why I was confused it worked on my machine. The problem is that the `platform` command is not inside the go project that we are building from source. Instead it is coming from the webApp tarball. Do you where the source for this tarball is? It might be better to build the go binary there, otherwise we have to restrict the platform to x86_64.
