From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: openjdk: 11.0.2 -> 12
Date: Wed, 03 Apr 2019 18:55:10 +0000
Message-ID: <58602.c479615745@nixpkgs.nixlore.dev>
In-Reply-To: <58602@nixpkgs.nixlore.dev>
References: <58602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58602#issuecomment-479615745
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And, actually, I would actually also like to even go as far as *removing* Java 8 (gasp) and replacing it everywhere with Java 11 in Nixpkgs. We could keep JDK8 around in something like [NUR](https://github.com/nix-community/NUR) for people who really need it.

There's another benefit to this other than less version maintenance: by doing this, we could also perhaps finally destroy the `oraclejdk` expressions -- for JDK 8, they had feature differences that distinguished them and made the Oracle package a requirement for some things. But, as of JDK 11 there are no actual feature differences between the two, so all uses of OracleJDK in our expressions can hopefully be replaced by OpenJDK, providing we could fix a few packaging issues. This would allow us to remove a bunch of extra crud and get rid of a common proprietary Nix package.

EDIT: I believe there actually is still *one* distinction between OpenJDK and OracleJDK: OracleJDK supports and ships JavaCard support (Java 5), which some Nix *users* have expressed interest in maintaining. However, 1) this is not actually a dependency of any of our actual *packages*, it is a thing (some) users use themselves, and 2) even then, I truly do not believe this is a significant enough portion of the userbase to justify keeping the Oracle JDK expressions around, or at least inside the main Nix tree. If JavaCard/JDK8/OracleJDK is really desired, I think it should be maintained somewhere such as NUR.

I think doing all this would vastly reduce the necessary maintenance burden for various packages and largely cut down on confusion for users (it's honestly confusing to *me* why we have all these things!)
