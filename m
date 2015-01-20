From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Perl: URI 1.60 -> 1.65, TaskPlack 0.25 -> 0.28, hash fixes
Date: Tue, 20 Jan 2015 07:03:13 +0000
Message-ID: <5859.c70612497@nixpkgs.nixlore.dev>
In-Reply-To: <5859@nixpkgs.nixlore.dev>
References: <5859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5859#issuecomment-70612497
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Yeah, I was cheating a bit and using Travis as a big test hammer.)

The errors seem unrelated to my update, though. A whole bunch of 404/50whatevers leading to dependency failures. Trying it locally:

$ nix-env -f ~/Hacking/nixpkgs --show-trace -iKA pkgs.perlPackages.NetAmazonEC2

 ...

output path ‘/nix/store/kq9ish8mm7hhxlwwg87c8lym014jf7ri-Net-Amazon-EC2-0.14-stanaka-bc66577e13.zip’ should have sha256 hash ‘1c0k3addkaaf4zj7z87svm9xc3c06v0r06rf5rpqmps413lqisbn’, instead has ‘1a46lcphsrvi0ypgk64qwan3zfar6f1ha4z2w4ly7ga6lwrb2a1c’

Down the rabbit hole I go.

Edit: so [the upstream github commit zip](https://github.com/stanaka/net-amazon-ec2/zipball/bc66577e1312e828e252937d95f9f5f637af6a0b) has actually changed its hash. I don't know enough about github to know why that wouldn't be completely insane.
