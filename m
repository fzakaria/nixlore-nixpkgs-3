From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mopidy is broken
Date: Thu, 07 Dec 2017 16:36:01 +0000
Message-ID: <32234.c350022632@nixpkgs.nixlore.dev>
In-Reply-To: <32234@nixpkgs.nixlore.dev>
References: <32234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32234#issuecomment-350022632
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think its due to https://github.com/NixOS/nixpkgs/pull/30606 which permits only Python *modules* inside `extraLibs`. Mopidy is a Python application, therefore not marked as a package providing Python modules, and as such its not included in the environment.

What are the `cfg.extensionPackages` for? Are these packages that Mopidy needs to be able to import from? Or do they need to be on `PATH`?
