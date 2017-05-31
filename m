From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Generalize notion of arch-dependent modules
Date: Wed, 31 May 2017 20:59:11 +0000
Message-ID: <26287.c305315611@nixpkgs.nixlore.dev>
In-Reply-To: <26287@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287#issuecomment-305315611
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @edolstra for general approval, @vcunat for video, @ericsagnes for input methods, @nbp for `types.function` (random people that I remembered to be involved in something close).

Checklist:
- [x] Test desktop environments (tested Xfce, others should be same)
- [ ] Verify there are no places `systemd.services.foo.environment.NAME = null` is used
- [x] Test multiarch OpenGL, Vulkan, VDPAU, VA-API
- [x] Test multiarch input methods
- [ ] Fix GTK2 engines search (it stops after the first module with given name is found and then fails if the architecture is invalid)
- [ ] Fix GIO modules search (same as GTK2 engines)
- [ ] Test multiarch sane
- [ ] Figure out how to patch `fglrx`
- [ ] Add changelog entry
- [ ] Document `types.function`
- [ ] Document how to add VDPAI/VA-API/whichever drivers
