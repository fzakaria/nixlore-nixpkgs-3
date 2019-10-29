From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-twitch: init a unstable-2019-05-20
Date: Tue, 29 Oct 2019 09:25:22 +0000
Message-ID: <72217.c547330382@nixpkgs.nixlore.dev>
In-Reply-To: <72217@nixpkgs.nixlore.dev>
References: <72217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72217#issuecomment-547330382
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh also, the issue with it failing to build:

Do
```
postPatch = ''
  chmod +x meson_post_install.py
  patchShebangs meson_post_install.py
'';
```

and make sure you have `python3` in `nativeBuildInputs`.
You'll need to do https://github.com/NixOS/nixpkgs/pull/72217#discussion_r339960374 as well.
