From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use fontconfig in a derivation?
Date: Fri, 16 Jun 2017 07:08:54 +0000
Message-ID: <26586.c308951249@nixpkgs.nixlore.dev>
In-Reply-To: <26586@nixpkgs.nixlore.dev>
References: <26586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26586#issuecomment-308951249
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It also strikes me as puzzling that python libraries that need access to the location of fonts, such as matplotlib and pyglet, don't get those environment variables built for them.

Users typically do not use them in derivations (aside from my example and what you're looking for) and so therefore the derivations do not include them. We could add a fontconfig hook like I made.

> In my case, the demos for psychopy that I am trying to run might need both matplotlib and pyglet. Is each of those going to require its own unique FONT_CONFIG line?

If I understand correctly, each demo will be a derivation. Therefore, each demo will have to have a fontconfig. Again, when using a hook, its very easy, just add the hook to the `buildInputs` and you're done.

Also, `pyglet.lib.load_library('fontconfig')` is likely using a FFI and we do not support that. Instead, we hardcode paths to libraries.
