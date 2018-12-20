From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudfoundry-cli: fix build on multiple platforms, notably darwin. also bump -> 6.41.0
Date: Thu, 20 Dec 2018 10:46:59 +0000
Message-ID: <52519.c448953904@nixpkgs.nixlore.dev>
In-Reply-To: <52519@nixpkgs.nixlore.dev>
References: <52519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52519#issuecomment-448953904
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you make the package install to $bin and remove `remove-references-to`?
buildGoPackage will then take care of removing go compiler references.
