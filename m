From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bump Gnome to 3.18
Date: Thu, 24 Sep 2015 10:57:25 +0000
Message-ID: <10031.c142893619@nixpkgs.nixlore.dev>
In-Reply-To: <10031@nixpkgs.nixlore.dev>
References: <10031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10031#issuecomment-142893619
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've updated libsigc++, glib, cairomm, glibmm... and pangomm has this horrible code in context.h:

```
  Context(Context&& src) noexcept;
```

That double & is really invalid C++.
