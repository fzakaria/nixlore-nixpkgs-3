From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Fetch one of
Date: Sat, 15 Oct 2016 16:20:53 +0000
Message-ID: <19582.c253994197@nixpkgs.nixlore.dev>
In-Reply-To: <19582@nixpkgs.nixlore.dev>
References: <19582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19582#issuecomment-253994197
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like the use of strings like `fetchurl` and `requireFile`. Why not use the functions directly? I doubt the actual fetchers used (and that need to listed as arguments) will need to change often, so this seems just as amenable to automated generation/updates:

```
src = {
  "x86_64-linux-demo" = fetchurl {
    url = "http://files.renoise.com/demo/Renoise_3_0_1_Demo_x86_64.tar.bz2";
    sha256 = "1q7f94wz2dbz659kpp53a3n1qyndsk0pkb29lxdff4pc3ddqwykg";
  };
  "x86_64-linux" = requireFile {
    url = "http://backstage.renoise.com/frontend/app/index.html#/login";
    name = "rns_3_0_1_linux_x86_64.tar.gz";
    sha256 = "1yb5w5jrg9dk9fg5rfvfk6p0rxn4r4i32vxp2l9lzhbs02pv15wd";
  };
  "i686-linux-demo" = fetchurl {
    url = "http://files.renoise.com/demo/Renoise_3_0_1_Demo_x86.tar.bz2";
    sha256 = "0dgqvib4xh2yhgh2wajj11wsb6xiiwgfkhyz32g8vnyaij5q8f58";
  };
  "i686-linux" = requireFile {
    url = "http://backstage.renoise.com/frontend/app/index.html#/login";
    name = "rns_3_0_1_reg_x86.tar.gz";
    sha256 = "1swax2jz0gswdpzz8alwjfd8rhigc2yfspj7p8wvdvylqrf7n8q7";
  };
}."${stdenv.system}${demoStr}";
```
