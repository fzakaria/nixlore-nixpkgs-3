From: "rgoulter" <rgoulter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using ssh fails with: No user exists for uid 17342423423
Date: Fri, 04 Feb 2022 13:53:00 +0000
Message-ID: <64665.c1030004476@nixpkgs.nixlore.dev>
In-Reply-To: <64665@nixpkgs.nixlore.dev>
References: <64665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64665#issuecomment-1030004476
X-GitHub-Login: rgoulter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pavel-kru It's likely you've got the same error as above. First thing to try would be FRidh's solution. Look for a file like `libnss_sss.so.2` in your system. Its name might be different. It might be in a different location than `/lib/x86_64-linux-gnu/`.

Once you know the location of that file, you can try setting the `LD_PRELOAD` environment variable to point to that. e.g. in your shell running:

```
export LD_PRELOAD=/lib/x86_64-linux-gnu/libnss_sss.so.2
```
