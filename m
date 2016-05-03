From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Just strip everything by default
Date: Tue, 03 May 2016 09:59:28 +0000
Message-ID: <15087.c216484719@nixpkgs.nixlore.dev>
In-Reply-To: <15087@nixpkgs.nixlore.dev>
References: <15087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15087#issuecomment-216484719
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, Look no further, the issue is obviously in the patch as it overrides $out

``` diff
+            if out=$(strip $commonStripFlags $stripFlags "$f" 2>&1); then
```

I need to make my variables local!
I will submit a better version soon, but feel free to do it before me if you feel so.
