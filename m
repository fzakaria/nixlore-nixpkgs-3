From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libosmocore: 0.9.6 -> 0.12.1
Date: Sat, 08 Dec 2018 17:17:54 +0000
Message-ID: <51742.c445474994@nixpkgs.nixlore.dev>
In-Reply-To: <51742@nixpkgs.nixlore.dev>
References: <51742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51742#issuecomment-445474994
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fix would be:

```diff
+#if defined(__APPLE__)
+typedef int clockid_t;
+#endif
```

in the header file in question
