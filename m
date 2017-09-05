From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages uses dependencies from wrong package set
Date: Tue, 05 Sep 2017 11:58:02 +0000
Message-ID: <27083.c327154035@nixpkgs.nixlore.dev>
In-Reply-To: <27083@nixpkgs.nixlore.dev>
References: <27083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27083#issuecomment-327154035
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have an example of the manual override for use as a temporary workaround?

put into the package declaration block in `emacs-packages.nix`:

    evil-org = (melpaPackages self).evil-org.override {
      org = (elpaPackages self).org;
    };

Seems to work.

>> if we switch to "package from the same set first" approach and make `emacsWithPackages` fail when it has two versions of the same package
>
> 👍

Let's wait and see what @ttuegel has to say about this.
