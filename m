From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] gnome3_22: call for testing
Date: Thu, 20 Oct 2016 15:47:54 +0000
Message-ID: <19081.c255145682@nixpkgs.nixlore.dev>
In-Reply-To: <19081@nixpkgs.nixlore.dev>
References: <19081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19081#issuecomment-255145682
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat i dont think there's an automated way.
This is how I do manual forward porting of the changes:

Assume I copied gnome3.20 to gnome3.22 at commit COPY
```
git format-patch COPY..HEAD -- pkgs/desktops/gnome-3/3.20
sed -i 's,gnome-3/3.20,gnome-3/3.22,g' *.patch
git am < *.patch
```
And optionally squash the imported commits into the _init at 3.22_ commit
