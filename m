From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox test is failing
Date: Tue, 13 Jan 2015 01:53:18 +0000
Message-ID: <5708.c69682695@nixpkgs.nixlore.dev>
In-Reply-To: <5708@nixpkgs.nixlore.dev>
References: <5708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5708#issuecomment-69682695
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for the different hashes is that VirtualBox built for the NixOS service module has hardening enabled by default, while the package itself by default does not have it enabled in order to make it usable without the host's kernel kernel additions.

As for the tests, I'm going to look into this...
