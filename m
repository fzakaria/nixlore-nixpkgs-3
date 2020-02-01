From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical applications do not use Ubuntu's gtk theme correctly
Date: Sat, 01 Feb 2020 01:17:03 +0000
Message-ID: <24006.c580973987@nixpkgs.nixlore.dev>
In-Reply-To: <24006@nixpkgs.nixlore.dev>
References: <24006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24006#issuecomment-580973987
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting something like this `GTK_PATH="${gtk-engine-murrine}/lib/gtk-2.0:${gtk_engines}/lib/gtk-2.0"` might help for the GTK 2 apps regarding 

```
(quartus:14678): Gtk-WARNING **: 10:21:46.558: Unable to locate theme engine in module_path: "murrine",
```

We generally consider theming user’s responsibility as we cannot know what theme and engine they like.
