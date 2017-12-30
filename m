From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.mediaplayer: init at 3.5
Date: Sat, 30 Dec 2017 01:30:36 +0000
Message-ID: <33180.c354520159@nixpkgs.nixlore.dev>
In-Reply-To: <33180@nixpkgs.nixlore.dev>
References: <33180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33180#issuecomment-354520159
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build with sandboxing enabled without the following:

```
  postPatch = ''
    chmod +x meson_post_install.py
    patchShebangs meson_post_install.py
  '';
```
