From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xpra: xpra_Xdummy 3.0 crashes
Date: Sat, 16 May 2020 17:50:38 +0000
Message-ID: <85694.c629682942@nixpkgs.nixlore.dev>
In-Reply-To: <85694@nixpkgs.nixlore.dev>
References: <85694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85694#issuecomment-629682942
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so, `xpra.x11.fakeXinerama.find_libfakeXinerama()` will try to locate libfakeXinerama using ld and upon success, tries to record its SONAME (it doesn't have one so that fails), then tries to find it manually in $LD_LIBRARY_PATH, (which fails), then tries ldconfig -p (which returns None), then tries to find it manually in $LD_LIBRARY_PATH but in a different function. That function can and should be side-stepped altogether by setting fake-xinerama upfront. investigating this now.
