From: "01mf02" <01mf02@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK themes and icons can be selected, but not loading.
Date: Sat, 13 Aug 2016 13:26:28 +0000
Message-ID: <13537.c239620836@nixpkgs.nixlore.dev>
In-Reply-To: <13537@nixpkgs.nixlore.dev>
References: <13537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13537#issuecomment-239620836
X-GitHub-Login: 01mf02
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also affected by this problem.
Wouldn't just adding

```
 postInstall = '''${gtk.dev}/bin/gtk-update-icon-cache' "$out/share/icons/Elementary" '';
```

be enough to make at least the elementary-icon-theme package work?
(I unfortunately can't test it right now, as I did set up NixOS just one hour ago and don't know how to change packages locally yet.)
