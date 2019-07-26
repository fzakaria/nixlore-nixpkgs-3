From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_netsurf:_3.5_=E2=86=92_3.9?=
Date: Fri, 26 Jul 2019 02:59:42 +0000
Message-ID: <65360.c515289871@nixpkgs.nixlore.dev>
In-Reply-To: <65360@nixpkgs.nixlore.dev>
References: <65360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65360#issuecomment-515289871
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooh, glossed over your commit and it does look good. It at least looks like it has better handling of the ca bundle. I will look at it more in details tomorrow or during the week-end.

Why is the ca bundle patch only applied for GTK builds?

```
   patches =
    if (gtk2Support || gtk3Support)
      then [ ./find-ca-bundle.patch ]
      else [ ];
```

Well, I see the patch is for the gtk frontend in the code; is there an equivalent patch for framebuffer (would it even be needed?). And thanks for the invocation for the sixel (framebuffer) variant, this'll end up being useful.
