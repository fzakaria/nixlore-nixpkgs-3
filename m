From: "Nekroze" <Nekroze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker service not starting with ZFS storage driver.
Date: Wed, 06 Jul 2016 22:34:11 +0000
Message-ID: <10492.c230927490@nixpkgs.nixlore.dev>
In-Reply-To: <10492@nixpkgs.nixlore.dev>
References: <10492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10492#issuecomment-230927490
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edude03 Similar question to @nathan7 but more specifically, is your docker dir (/var/lib/docker by default I believe) a mounted zfs filesystem?

I don't believe there has been a regression in the code and the error does mention you may have the wrong filesystem type.

The way it works is that docker will create zfs datasets for containers/images that are subsets of the zfs dataset on which your docker dir is located.
