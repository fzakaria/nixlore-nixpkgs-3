From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Group management is broken
Date: Fri, 21 Sep 2018 11:15:48 +0000
Message-ID: <46966.c423498238@nixpkgs.nixlore.dev>
In-Reply-To: <46966@nixpkgs.nixlore.dev>
References: <46966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46966#issuecomment-423498238
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c Thank you for your high quality insights.

Is there any resource which states that `nixos-rebuild switch` is allowed to be non-atomic? 

If there is not, I think that's the bug here and that should be resolved. Documenting it seems like a way to dramatically reduce the value proposition of NixOS. E.g. at that point you can just as well run e.g. Ansible or Puppet with a complex chain of deployment tools to actually obtain such a guarantee. 

It's a fairly fundamental feature or non-feature. NixOS claims it is "fully declarative" on its website, which it won't be anymore when this `nixos-rebuild switch` is documented to not be atomic. I would not be able in good conscience to continue to say it is "fully declarative". So, if a documentation change is implemented a website change should also be done.
