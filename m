From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.stack doesn't properly have network access (when run inside Docker)
Date: Mon, 18 Sep 2017 00:35:59 +0000
Message-ID: <15168.c330105631@nixpkgs.nixlore.dev>
In-Reply-To: <15168@nixpkgs.nixlore.dev>
References: <15168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15168#issuecomment-330105631
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error happens when /etc/protocols doesn't exist. I've accidentally made Docker images without this file and had exactly the same problem with Haskell code.

We need to add "iana_etc" to the Docker images.
