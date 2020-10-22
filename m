From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide options for storing secrets outside the Nix store
Date: Thu, 22 Oct 2020 18:03:51 +0000
Message-ID: <24288.c714664457@nixpkgs.nixlore.dev>
In-Reply-To: <24288@nixpkgs.nixlore.dev>
References: <24288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24288#issuecomment-714664457
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that [`virtualisation.oci-containers.containers.<name>.environment`](https://search.nixos.org/options?show=virtualisation.oci-containers.containers.%3Cname%3E.environment&query=virtualisation.oci-containers.containers.%3Cname%3E.environment&from=0&size=15&sort=relevance&channel=unstable) doesn't allow scripting:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/oci-containers.nix#L242

Container environment variables are frequently used for secrets, too, thus I think we should provide an easy way to include them.
I see a few different ways to solve this:
- stop escaping the value of the environment variables and thus allow for shell scripting (potentially breaking current configs)
- add an `environmentFiles` option that reads variables from files, similar to the `passwordFile` options
- add an option or separate config to opt-in to shell scripting in environment variables
