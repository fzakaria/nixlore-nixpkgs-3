From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Mon, 07 Apr 2025 21:47:10 +0000
Message-ID: <67576.c2784704716@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-2784704716
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the source, the migration copies the `~/.config/GIMP/2.10/menurc` file:

https://gitlab.gnome.org/GNOME/gimp/-/blob/14b1c1127379d775d361a1053db989d40b70044b/app/core/gimp-user-install.c#L1316

And the copying preserves the permissions of the original file:

https://gitlab.gnome.org/GNOME/gimp/-/blob/14b1c1127379d775d361a1053db989d40b70044b/app/config/gimpconfig-file.c#L232

So if the original file is read-only, the new one will be too:

```ShellSession
$ ls -la ~/.config/GIMP/2.10/menurc
-r--r--r-- 1 jtojnar users 117 Apr 29  2020 /home/jtojnar/.config/GIMP/2.10/menurc
```

And looks like the original file was just copied from store:

https://gitlab.gnome.org/GNOME/gimp/-/blob/GIMP_2_10_38/app/core/gimp-user-install.c#L836
