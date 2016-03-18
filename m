From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Expose arguments provided by callPackage on the derivation.
Date: Fri, 18 Mar 2016 21:57:13 +0000
Message-ID: <13890.c198560099@nixpkgs.nixlore.dev>
In-Reply-To: <13890@nixpkgs.nixlore.dev>
References: <13890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13890#issuecomment-198560099
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`replaceDependencies` is not seamless as it requires that all our users have to follow recommendation for patching their configuration.  Which by definition is not accessible to every user.

Before using NixOS, when was the last time you had to modify a file to apply a security update?

The pull request #10851 is a big step forward in removing the need to have a manual process for applying security updates.  To achieve that, we need to be able to query the dependencies of the packages.  So far, there is no other way than looking into what got provided when the function got called with the `callPackage` function.
