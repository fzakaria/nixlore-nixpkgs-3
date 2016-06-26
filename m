From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adapta-gtk-theme: 3.21.2 -> 3.21.3.1
Date: Sun, 26 Jun 2016 11:03:51 +0000
Message-ID: <16392.c228595776@nixpkgs.nixlore.dev>
In-Reply-To: <16392@nixpkgs.nixlore.dev>
References: <16392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16392#issuecomment-228595776
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it a bit further (see 42e579622fc43d4e09df2921d89a2ff68271dacc). The "bundle exec" would use the version in the project instead of the provided-one. I also had to bump the version to solve encoding issues in the sass files.

Now it's complaining that some files cannot be copied:

```
cp: cannot stat './asset/assets-gtk3/calendar-day-selected@2.png': No such file or directory
cp: cannot stat './asset/assets-gtk3/calendar-day-selected.png': No such file or directory
cp: cannot stat './asset/assets-gtk3/checkbox-active-selectionmode@2.png': No such file or directory
...
```
