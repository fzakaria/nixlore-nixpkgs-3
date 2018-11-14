From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtools: 4.0.19 -> 4.0.20
Date: Wed, 14 Nov 2018 16:34:13 +0000
Message-ID: <50351.c438727746@nixpkgs.nixlore.dev>
In-Reply-To: <50351@nixpkgs.nixlore.dev>
References: <50351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50351#issuecomment-438727746
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From macOS build:

```
int dos_to_wchar(doscp_t *cp, char *dos, wchar_t *wchar, size_t len)
    ^
./file_name.h:34:5: note: previous declaration is here
int dos_to_wchar(doscp_t *fromDos, const char *dos, wchar_t *wchar, size_t len);
```

looks like the constness can be easily fixed here.
