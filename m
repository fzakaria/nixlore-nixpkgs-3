From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pango, pygtk: fixing up newer pango and pygtk
Date: Wed, 27 Nov 2019 15:06:02 +0000
Message-ID: <74282.c559125236@nixpkgs.nixlore.dev>
In-Reply-To: <74282@nixpkgs.nixlore.dev>
References: <74282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74282#issuecomment-559125236
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or just drop the single virtual call https://github.com/flathub/org.glimpse_editor.Glimpse/blob/master/patches/pygtk-Drop-the-PangoFont-find_shaper-virtual-method.patch. Alatiera is planning an upstream MR.

Hm, yeah, maybe we should just go down that route after all. Even if there is still code using this, my intuition would be that it's probably not too hard to patch, if the code can't be deprecated. At this point after a bit of digging, and as has been mentioned before, I think that we might have enough reasons to maybe not proceed with splitting the pango versions and instead deprecate as many pygtk things as we can, go with the removal of the find_shaper binding (above patch), update whatever is possible to python3 and pygtk-alternatives and then see. Since we already can't seem to be able to get away with something "simple".

And this PR we could convert to just a version bump (+ pytgtk patches) and possibly track the things from here.

What do you think?
