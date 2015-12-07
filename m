From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: Generate Diffie-Hellman parameters
Date: Mon, 07 Dec 2015 16:57:09 +0000
Message-ID: <11505.c162591554@nixpkgs.nixlore.dev>
In-Reply-To: <11505@nixpkgs.nixlore.dev>
References: <11505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11505#issuecomment-162591554
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman What would be the alternative to a nixos module? The thing is that I would like to wrap the openssl call and utilize nix as a cache. Should this functionality rather be implemented in a function like `fetchurl` that just returns the path to the file in the nix store? What would be the right place to define the function?

That would also solve your second remark because this function could be used in the config file template of the dependent service.

@oxij Nope, as @lethalman said the build is of course non-deterministic but the store path is derived from the build inputs not the outputs. So the dhparams will for example be regenerated if there were changes to openssl, which is admittedly still a bit overkill.

@peti The SSH DH moduli have another format and should be generated with `ssh-keygen -G` and `ssh-keygen -T`. We should also add a conditional to regenerate the moduli in the `services.openssh` module because OpenSSH ships a static set.

Keep in mind that generating 4096 bits DH parameters can take a very long time, especially on VMs (few minutes on my X250). The SSH moduli generation takes even longer (~12h on my X250). When doing deployments i.e. with nixops it makes sense to generate DH parameters in advance and just use them on all hosts. This is not a security risk. It's just recommended not to use the default ones.
