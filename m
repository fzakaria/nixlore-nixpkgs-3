From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: 1.3.52 -> 4.1.9 and refactor
Date: Wed, 21 Feb 2018 15:22:49 +0000
Message-ID: <34194.c367361436@nixpkgs.nixlore.dev>
In-Reply-To: <34194@nixpkgs.nixlore.dev>
References: <34194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34194#issuecomment-367361436
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Thank you for your review! As you can see, I'm a Nix(OS) newbie so your hints are highly appreciated.
With help of @Lassulus I entirely rebuilt this PR from scratch.

> This doesn't build for me; probably needs hardeningDisable = [ "format" ]; because of kernel module errors.

Um, it works here without `hardeningDisable`. Have you enabled any special hardening options that I can enable as well to see if it still works?

> Before you fix my other comments -- are you sure FHS environment is really necessary? Binary corruption can be possibly fixed with just dontStrip = true;.

Sadly, yes. When creating the PR from scratch, I tried again with `dontStrip`. However, the binary is already stripped so I doubt that strip would do anything. Also, it only works when removing `--set-rpath` from patchelf, so I think that patchelf causes the binary corruption. When using `ldd`, it cannot read the rpath when it's patched.
So yes, the FHS env seems to be required.

> P.S.: I don't have hardware to test this, so I rely on you saying that it works.

It works here, but of course, it's better to have more testers. I'll ask a friend of mine who also runs NixOS to test it, too, but that's all I can do. **EDIT:** It works for him

> My memory is hazy but I think this service is started automatically by udev rules, so no need for that.

Your memory is correct ;) I removed the `RequiredBy`

> Won't other files, like udev rules, be hidden in package because of that indirection?

Yes, but that should be fixed now with the `symlinkJoin`.
