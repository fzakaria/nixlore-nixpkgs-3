From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many of our NixOS services run as root and shouldn't
Date: Sun, 02 Oct 2016 20:01:12 +0000
Message-ID: <11908.c250992065@nixpkgs.nixlore.dev>
In-Reply-To: <11908@nixpkgs.nixlore.dev>
References: <11908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11908#issuecomment-250992065
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see why this restriction "makes things worse"

In my opinion It makes things more complicated by requiring another step before running the program with really no benefit.

> I wouldn't want a rogue process to be able to bind on port 22!

If sshd or some other server it's running already it won't be able to bind, and if there's none what's the problem with that? You shouldn't rely on the port number for security. You have to verify the fingerprint (for ssh) or a certificate (for a webserver).
