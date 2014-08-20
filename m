From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] Problem setting extraGroups for a user
Date: Wed, 20 Aug 2014 12:56:52 +0000
Message-ID: <3071.c52773358@nixpkgs.nixlore.dev>
In-Reply-To: <3071@nixpkgs.nixlore.dev>
References: <3071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3071#issuecomment-52773358
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar problem when (re)creating a user in declarative style after having it removed with `userdel`.  However, i had both `group = "users"` and `extraGroups = [ "wheel" ];`, and still the created user was not a member of wheel.
