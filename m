From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 19.1.5 -> 19.2.0
Date: Sat, 05 Oct 2019 17:51:45 +0000
Message-ID: <69537.c538673103@nixpkgs.nixlore.dev>
In-Reply-To: <69537@nixpkgs.nixlore.dev>
References: <69537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69537#issuecomment-538673103
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks SDL2: https://bugzilla.libsdl.org/show_bug.cgi?id=4797

I fixed it here with the following overlay:

```nix
  SDL2 = super.SDL2.overrideAttrs (attrs: {
    postPatch = ''
      substituteInPlace include/SDL_opengl_glext.h \
        --replace "typedef ptrdiff_t GLsizeiptr;" "typedef signed long int khronos_ssize_t; typedef khronos_ssize_t GLsizeiptr;" \
        --replace "typedef ptrdiff_t GLintptr;" "typedef signed long int khronos_intptr_t; typedef khronos_intptr_t GLintptr;"
    '';
  });
```
