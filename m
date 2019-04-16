From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libtool on darwin
Date: Tue, 16 Apr 2019 02:12:45 +0000
Message-ID: <6163.c483484186@nixpkgs.nixlore.dev>
In-Reply-To: <6163@nixpkgs.nixlore.dev>
References: <6163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6163#issuecomment-483484186
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what's changed in the intervening years. I see that `crypto++` has a darwin-specific patch that might help in a similar situation.

```
-AR = libtool
-ARFLAGS = -static -o
+AR = ar
+ARFLAGS = cru
```
