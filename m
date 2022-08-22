From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS image generation tests
Date: Mon, 22 Aug 2022 21:07:15 +0000
Message-ID: <24973.c1223046433@nixpkgs.nixlore.dev>
In-Reply-To: <24973@nixpkgs.nixlore.dev>
References: <24973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24973#issuecomment-1223046433
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am interested into picking this up, first I have questions.

Currently, `qemu-vm` runs `make-disk-image` to create its store image and run tests over it.
We would like to test `make-disk-image`, so we have two conceptual ways:

- we create a VM test with the proper contents and it uses `make-disk-image` : we do this all the time ;
- we create a VM test and we want to invoke `make-disk-image` **directly** ourselves with our parameters and say to the VM : boot this image and not the usual `storeImage` : we rarely do this, except in `makeEc2Test` (which is currently broken due to QEMU changes, I submitted #187855 to fix it, but `amazon-init` seems broken for now).

So, my question is: what do we want to test in (2) that we do not in (1) ?
Some options are obviously not covered, but a simple answer would be : we can create more knobs in `qemu-vm` to expose them, the ultimate knob being replacing the whole image.

Note that there are definitely some difficult API design decisions as `fileSystems` is generated carefully and passing an arbitrary image would require to scrap everything I guess and relies on sound image generation.

That being said, once we have consensus on goals, my plan is more or less the following one:

- Create an intermediate mechanism called `makeTestFromImage` which would be a lower-level primitive for `makeEc2Test` and even `makeTest` (but not right right now I guess, because the way QEMU VM modules is architectured, it is not super easy to achieve).
- Rewrite EC2/OpenStack tests on the top of it.
- Ideally, I'd like to create new image tests such as Proxmox image tests, using `vma extract && qemu-img convert` for example.
- Test `make-disk-image` over the cartesian product of all options we are interested in.

I would also be interested into exercising limits of `cptofs` as there are some bugs we have seen on those, on multiple platforms.

What do you say?

**EDIT** : I forgot, but we need better "machine-level" testing primitives, e.g. "this machine does not boot", "this machine does boot" in our Python driver to have interesting tests.
