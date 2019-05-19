From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Sun, 19 May 2019 14:27:22 +0000
Message-ID: <61366.c493761858@nixpkgs.nixlore.dev>
In-Reply-To: <61366@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#issuecomment-493761858
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Emptying the trash results in
> 
> ```
> (dde-file-manager:18488): GLib-GIO-ERROR **: 00:55:03.494: Settings schema 'com.deepin.dde.sound-effect' is not installed
> ```
> 
> So I'm guessing some code brings in a transitive dependency on that settings schema.

Deepin settings schemas are provided by [`deepin-desktop-schemas`](https://github.com/linuxdeepin/deepin-desktop-schemas). I have added it as a dependency, together with `wrapGAppsHook`. It seems to fix this issue.
