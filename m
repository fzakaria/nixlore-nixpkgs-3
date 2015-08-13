From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos module for accepting licenses
Date: Thu, 13 Aug 2015 14:51:03 +0000
Message-ID: <9234.c130717790@nixpkgs.nixlore.dev>
In-Reply-To: <9234@nixpkgs.nixlore.dev>
References: <9234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9234#issuecomment-130717790
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A naive, untested suggestion:

`myoraclejdk = pkgs.oraclejdk.override { license = accepted; };`

... or some mechanism _outside_ of nixpkgs to override the `src` and the `license` attrs. That way nixpkgs has correct license information, and you can use a local repository of tarballs or whatever for the closed source, proprietary software.
