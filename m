From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: initialize
Date: Tue, 14 Feb 2017 19:28:14 +0000
Message-ID: <22634.c279809452@nixpkgs.nixlore.dev>
In-Reply-To: <22634@nixpkgs.nixlore.dev>
References: <22634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22634#issuecomment-279809452
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ekleog We don't have a policy around the approved changes feature yet.

You may want to use different dhparams per service if you want to make fingerprint TLS harder. For instance if you run multiple tor hidden services you might want to hide the fact that they're running on the same machine. There are other fingerprinting techniques of course, but dhparams is one of them and if you use custom dhparams it's even more important to use different ones. ;)
