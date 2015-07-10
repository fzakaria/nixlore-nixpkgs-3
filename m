From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multilib gcc fails to build
Date: Fri, 10 Jul 2015 07:48:41 +0000
Message-ID: <8706.c120271796@nixpkgs.nixlore.dev>
In-Reply-To: <8706@nixpkgs.nixlore.dev>
References: <8706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8706#issuecomment-120271796
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change to gcc, it builds and seems to create a proper env:

```
-    ${if enableMultilib then "--disable-libquadmath" else "--disable-multilib"}
+    ${if enableMultilib then "--enable-multilib --disable-libquadmath" else "--disable-multilib"}
```

However, it looks more a workaround than a proper fix, since --enable-multilib is the default, but the configure step seems to not find the proper headers/libs. @svanderburg any clue?
