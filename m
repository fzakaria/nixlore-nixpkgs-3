From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Wed, 14 Nov 2018 10:15:17 +0000
Message-ID: <49228.c438610263@nixpkgs.nixlore.dev>
In-Reply-To: <49228@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#issuecomment-438610263
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at it some more:

- I think

-  system-sendmail = callPackage ../servers/mail/system-sendmail { };
+  system-sendmail = lowPrio (callPackage ../servers/mail/system-sendmail { });

and

-    platforms = platforms.linux;
+    platforms = platforms.unix;

- Also, about defaulting to `1h`. Would it recheck all feeds every hour or would it respect recheck time supplied by the feeds themselves? It would be unfortunate if the former. In any case, I suggest setting it to at least `12h` by default.
