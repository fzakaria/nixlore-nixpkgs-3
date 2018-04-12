From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use openssl 1.1 by default
Date: Thu, 12 Apr 2018 16:44:18 +0000
Message-ID: <22357.c380870675@nixpkgs.nixlore.dev>
In-Reply-To: <22357@nixpkgs.nixlore.dev>
References: <22357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22357#issuecomment-380870675
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like a lot of the changes could be comfortably put into master without bumping the default OpenSSL version. Like adding `pkgconfig` to svn, making packages that rely strongly on OpenSSL 1.0.2 specify explicitly that in their dependencies, etc.

So perhaps easiest to split it up and put the "no regrets" changes directly into master, and then what's left is the core of changes that rely on OpenSSL 1.1 being the default?
