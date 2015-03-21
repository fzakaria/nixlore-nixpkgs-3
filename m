From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem attempting to mkMultiInstance
Date: Sat, 21 Mar 2015 17:20:10 +0000
Message-ID: <6784.c84399598@nixpkgs.nixlore.dev>
In-Reply-To: <6784@nixpkgs.nixlore.dev>
References: <6784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6784#issuecomment-84399598
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch expects that all options used by the nginx are declared in the submodule.  This is not the case, and if the content of the instances were evaluated you will have noticed that many options are not defined.

Also, this patch expects that all definitions made within the submodule are visible into the parent module, but this is unfortunately impossible without an infinite recursion in the evaluation.

Also, as the instances config is never used, nor implicitly used, the result is that only the top-level expression is used.

So, to make it clear, if the nginx submodule defines `systemd.services`, the top-level should forward this option definition of each instance to the top-level option `systemd.services`.

The good news is that I might have a solution for this problem, the sad news, is that we would have to enumerate options which are visible within the instances.
