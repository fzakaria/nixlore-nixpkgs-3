From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make virtualisation.docker.storageDriver optional
Date: Sun, 04 Oct 2015 11:45:23 +0000
Message-ID: <10100.c145338156@nixpkgs.nixlore.dev>
In-Reply-To: <10100@nixpkgs.nixlore.dev>
References: <10100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10100#issuecomment-145338156
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor @lethalman I will investigate after lunch.

If I understand correctly the problem you are trying to work-around is the fact that mandatory options do not output any detailed information, right?

You don't need a nullOr type to add this assertion, the module system can let you query if an option is defined or not, by adding the `options` attribute and by looking at `options.virtualisation.docker.storageDriver.isDefined` attribute but I understand that this could be something that we can automate.
