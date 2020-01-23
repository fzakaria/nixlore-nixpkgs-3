From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: breeze icons missing in digikam, qt5ct
Date: Thu, 23 Jan 2020 01:46:59 +0000
Message-ID: <78225.c577467975@nixpkgs.nixlore.dev>
In-Reply-To: <78225@nixpkgs.nixlore.dev>
References: <78225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78225#issuecomment-577467975
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using:

 ```XDG_CURRENT_DESKTOP=kde QT_QPA_PLATFORMTHEME="qt5ct" strace qt5ct```

And searching for ```share/icons``` I see it looking in these two locations:

```
stat("/home/acarrico/.local/share/icons"...
stat("/nix/store/s3774j50ympag50q9npjrwiw6wk9cmav-qt5ct-0.41/share/icons"...
```
But not in the nix store path where the icons reside. I can link that and see the icons in digikam:

```
$ ln -s /nix/store/1mpw4y0pgknjgrwlfq5av649bwb4qqgl-breeze-icons-5.61.0/share/icons/breeze .
$ ln -s /nix/store/1mpw4y0pgknjgrwlfq5av649bwb4qqgl-breeze-icons-5.61.0/share/icons/breeze-dark/ .
```

How is the icon location intended to be communicated?
