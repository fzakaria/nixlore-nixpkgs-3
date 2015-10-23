From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add services.jenkins.jobBuilder option
Date: Fri, 23 Oct 2015 15:57:38 +0000
Message-ID: <10551.c150616957@nixpkgs.nixlore.dev>
In-Reply-To: <10551@nixpkgs.nixlore.dev>
References: <10551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10551#issuecomment-150616957
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I'd do it differently for `jsonJobs`. `jsonJobs` should be just called `jobs` and be a structured Nix object, which will merge properly. Then the module takes care of calling `toJSON` on that and you avoid the issues you describe. Then there's a separate optional `yamlJobs` that's a string and merges normally. Or alternately, drop the YAML and stick to pure Nix :smile: I find it unlikely that many people will be in the midst of pure Nix configuration.nix and want to revert to unstructured stringly typed programming.
