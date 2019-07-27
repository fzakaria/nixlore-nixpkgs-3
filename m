From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_netsurf:_3.5_=E2=86=92_3.9?=
Date: Sat, 27 Jul 2019 22:44:32 +0000
Message-ID: <65360.c515718589@nixpkgs.nixlore.dev>
In-Reply-To: <65360@nixpkgs.nixlore.dev>
References: <65360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65360#issuecomment-515718589
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Additional CAs added through security.pki.certificates cannot be found [...]

Ah! Then I wouldn't think it would work with the self-contained option. It's likely more right to set it to the well-known configuration folder. Though, I further think that unsetting everything and relying on the intrinsic defaults in curl is the better solution. I am getting in touch with upstream to see what they think, and if I'm missing something.

> Considering the documentation for it states, "The framebuffer frontend is not a replacement for full native ports. It lacks functionality and flexibility compared to such implementations." How it acts versus how the GTK version acts might be purposeful design decisions though this is speculation on my part. Probably best to talk to upstream about it.

That was purely informational :). I was basically stating that using the framebuffer version with https is not unsafe, as it will not load pages when the validation fails. In this case it's important since it has the better behaviour of using the intrinsic defaults of curl instead of setting options when initializing.
