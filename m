From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove types.functionTo
Date: Sun, 07 Sep 2014 17:27:21 +0000
Message-ID: <3866.c54753663@nixpkgs.nixlore.dev>
In-Reply-To: <3866@nixpkgs.nixlore.dev>
References: <3866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3866#issuecomment-54753663
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem of functions, is that the default value and the definition cannot be automatically serialized, and thus tools such as the documentation / nixos-option / nixos-option-search have to deal with it.

Also, as strange as it might seems from a developer perspective, "function" is a term that a lot of persons forgot after college.  So suggesting to a user to write a function is bad.

> It does make me think whether there are no places where a function makes more sense than whatever it is currently using.

In general a user does not need to make a function, the only instance of a function which remains is not represented as a type in the module system.  This is for `nixpkgs.config.packageOverrides` (see http://nixos.org/nixos/manual/#sec-customising-packages ).
