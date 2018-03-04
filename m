From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document wrapGAppsHook
Date: Sun, 04 Mar 2018 04:47:53 +0000
Message-ID: <16285.c370201888@nixpkgs.nixlore.dev>
In-Reply-To: <16285@nixpkgs.nixlore.dev>
References: <16285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16285#issuecomment-370201888
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to know as well. Currently receiving this error:

```
(gpredict:7844): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
```

On one of the packages I'm trying to put into nixpkgs.

Apparently sometimes you need `gnome3.defaultIconTheme` for buildInputs.

So apparently all you need to do to use this is:

```
nativeBuildInputs = [ wrapGAppsHook ];
```
