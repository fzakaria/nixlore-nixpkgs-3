From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Provide users.setupHomeScript option
Date: Wed, 05 Aug 2015 09:49:36 +0000
Message-ID: <9073.c127940124@nixpkgs.nixlore.dev>
In-Reply-To: <9073@nixpkgs.nixlore.dev>
References: <9073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9073#issuecomment-127940124
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I agree with @jagajaga. This is more imperative than declarative, especially since the setup script is only run when the home directory is first created. A more declarative behavior would be something like `environment.etc`.

For specifying the initial contents of a home directory, the PAM module has an option `makeHomeDir` that copies the contents of `/etc/skel` on initial login, but I haven't tried it myself.
