From: "martijnvermaat" <martijnvermaat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: fix dependency on gnused in $PATH
Date: Tue, 07 Jun 2016 12:33:39 +0000
Message-ID: <15737.c224266293@nixpkgs.nixlore.dev>
In-Reply-To: <15737@nixpkgs.nixlore.dev>
References: <15737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15737#issuecomment-224266293
X-GitHub-Login: martijnvermaat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps I took to try and test the auto resizing codepath with a minimal `test.nix` and `test-ec2.nix`:
1. `nixops create -I nixpkgs=/path/to/nixpkgs-master ./test.nix ./test-ec2.nix -d test-ec2`
2. `nixops deploy -d test-ec2`
3. `nixops stop -d test-ec2`
4. In the AWS console, snapshot the volume, create a 30G volume from it, detach the old and attach the new.
5. `nixops start -d test-ec2`
6. Observe that the `/dev/xvda` is 30G but the root partition on it is still 20G.

Am I wrong expecting the partition to grow on boot?

When I deploy the same network with `deployment.ec2.ebsInitialRootDiskSize = 30`, the root partition _is_ actually 30G when it comes up.

Unrelated note: `nixops deploy` consistently fails for me on first run and finishes successfully instantly on the second try: [log output](http://sprunge.us/aVab)

@domenkozar
