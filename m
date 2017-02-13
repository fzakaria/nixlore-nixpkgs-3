From: "Lukasa" <Lukasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-urllib3 fails to build against libreSSL
Date: Mon, 13 Feb 2017 09:39:49 +0000
Message-ID: <22616.c279337195@nixpkgs.nixlore.dev>
In-Reply-To: <22616@nixpkgs.nixlore.dev>
References: <22616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22616#issuecomment-279337195
X-GitHub-Login: Lukasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey folks, I'm the urllib3 lead maintainer.

A quick note: we discovered this problem a while back and partially resolved it in shazow/urllib3#1014. That landed in urllib3 v1.19, so a simple fix here would be to upgrade the version nix is shipping. That will get your builds working again.

Longer term, I've opened shazow/urllib3#1116 which should prevent this problem from happening again.
