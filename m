From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 08 Aug 2017 11:05:44 +0000
Message-ID: <28029.c320923844@nixpkgs.nixlore.dev>
In-Reply-To: <28029@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#issuecomment-320923844
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried pretty hard to keep the behavior of `hardening{Enable,Disable}` the same as before. For example,

```
  hardeningEnable = [ "pie" ];
  hardeningDisable = [ "fortify" ];
```

should behave as before: add `"pie"` (which isn't/wasn't set by default), and remove `"fortify"` (which is/was otherwise set by default), while including all of the other default flags as before.

If there are any deviations that I'm missing, please do point them out.
