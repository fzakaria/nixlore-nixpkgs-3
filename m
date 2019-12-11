From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imgaug: 0.3.0-patch
Date: Wed, 11 Dec 2019 05:45:09 +0000
Message-ID: <67494.c564389800@nixpkgs.nixlore.dev>
In-Reply-To: <67494@nixpkgs.nixlore.dev>
References: <67494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67494#issuecomment-564389800
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When attempting to install the latest changes using `nix-env -f ./default.nix -iA 'pkgs.python3Packages.imgaug`, the tests for hang here:

```
test/augmenters/test_meta.py::TestAugmenter_augment_batches::test_augment_batches_list_of_list_of_invalid_datatype PASSED
```

The build just stops there, the `pytest` command is still running but with 0% CPU usage.
