From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: depending on derivation (built with Meson): derivation not added to PKG_CONFIG_PATH; derivation's own PKG_CONFIG_PATH not inherited
Date: Sun, 05 Aug 2018 23:58:57 +0000
Message-ID: <44515.c410557755@nixpkgs.nixlore.dev>
In-Reply-To: <44515@nixpkgs.nixlore.dev>
References: <44515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44515#issuecomment-410557755
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @jtojnar - turns out Meson's default pkg-config path of `/nix/store/[nonlibc]/lib/x86_64-linux-gnu/pkgconfig` was breaking things.

Fixed by forcing pkgconfig path with `install_dir : get_option('prefix') + '/lib/pkgconfig'` [here](https://github.com/siriobalmelli/nonlibc/blob/ade1cb64b57ec1790220bb0b318ffca2a2d14bbb/lib/meson.build#L32)

3. Thank you for clarification :)

4. I see. But nonlibc lists liburcu as a buildInput [here](https://github.com/siriobalmelli/nonlibc/blob/ade1cb64b57ec1790220bb0b318ffca2a2d14bbb/default.nix#L30) ... where should I declare liburcu so that a dependent of nonlibc will get it as well?
Right now I am obliged to declare it [in xdpacket's derivation](https://github.com/siriobalmelli/xdpacket/blob/0ecddaabca094ebdbbad22580221fb61c36c9042/default.nix#L35).
It's not the end of the world but would be cleaner to just inherit liburcu transparently when inheriting nonlibc.

5. Ah, makes sense - thank you.

6. Need to dig into this more ... will come back and clean this up - I need to read the docs for the Meson derivation. Info much appreciated.

7. Thanks; removed superfluous `inherit` stanzas.
