From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing users.extraUsers.<user>.openssh.authorizedKeys.keys does not remove /etc/ssh/authorized_keys.d/<user>
Date: Fri, 21 Apr 2023 16:04:59 +0000
Message-ID: <2559.c1518043058@nixpkgs.nixlore.dev>
In-Reply-To: <2559@nixpkgs.nixlore.dev>
References: <2559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2559#issuecomment-1518043058
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@grahamc as far as I can tell, only the directory ```ssh/authorized_keys.d/user``` is tracked in ```/etc/.clean```, not the keys, and so old keys will still hang around when the user removes or changes them. I would say that is still a security issue.~~
