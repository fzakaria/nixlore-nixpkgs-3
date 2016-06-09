From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Rework goPackages
Date: Thu, 09 Jun 2016 12:42:30 +0000
Message-ID: <16017.c224882883@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-224882883
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For packer I am seeing the following errors:

> go/src/github.com/mitchellh/packer/packer-4e5f651/post-processor/amazon-import/post-processor.go:126: cannot use config (type *"github.com/mitchellh/packer/vendor/github.com/aws/aws-sdk-go/aws".Config) as type *"github.com/mitchellh/packer/packer-4e5f651/vendor/github.com/aws/aws-sdk-go/aws".Config in argument to "github.com/mitchellh/packer/packer-4e5f651/vendor/github.com/aws/aws-sdk-go/aws/session".New

~~It might be related to the 1.6 update too, where the vendor/ is now imported by default.~~ it's something else.

packer is defined two times in the deps.nix: once on the top-level and once in the extraSrcs
