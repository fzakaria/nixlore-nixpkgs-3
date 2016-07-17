From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests fail due to failure to download curl source
Date: Sun, 17 Jul 2016 23:18:26 +0000
Message-ID: <16983.c233210078@nixpkgs.nixlore.dev>
In-Reply-To: <16983@nixpkgs.nixlore.dev>
References: <16983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16983#issuecomment-233210078
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz I left that to work through the night, hope it would get some results... I also did a manual look through recent commits but have no ideas what can cause this.

I think it would be very nice to have an ability in Nix to build a graph of dependencies, or a sorted tree like this:

```
-foo
  - libbar
    - glibc
  - libbaz
    - libquz
      - glibc
```

It would make debugging those issues _much_ simpler.
...wait a minute, I think I can try to script this...
