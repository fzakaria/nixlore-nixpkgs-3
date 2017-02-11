From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some user services have undeclared dependencies on X
Date: Sat, 11 Feb 2017 16:44:38 +0000
Message-ID: <22670.c279158505@nixpkgs.nixlore.dev>
In-Reply-To: <22670@nixpkgs.nixlore.dev>
References: <22670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22670#issuecomment-279158505
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the problem is that we can't depend on X directly when the user session starts. The new systemd 232 has graphical session targets which we have to try to integrate in order to fix this properly.
