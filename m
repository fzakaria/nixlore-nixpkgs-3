From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: usermod does not modify ownership in /nix/var/nix/
Date: Fri, 03 Mar 2017 15:32:06 +0000
Message-ID: <18089.c283984774@nixpkgs.nixlore.dev>
In-Reply-To: <18089@nixpkgs.nixlore.dev>
References: <18089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18089#issuecomment-283984774
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like `userdel` does not clean up these directories either.  If a user with the same name but a different UID is created afterwards, this results in wrong ownership.
