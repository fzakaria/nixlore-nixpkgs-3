From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{SC,sc}alendar: nullify to fix ofborg eval
Date: Tue, 26 Dec 2017 17:40:40 +0000
Message-ID: <33077.c353993598@nixpkgs.nixlore.dev>
In-Reply-To: <33077@nixpkgs.nixlore.dev>
References: <33077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33077#issuecomment-353993598
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, a more elegant fix (rather than the null hammer) may consist of:

```
  scalendar = markBroken (super.scalendar.override { SCalendar = null; });
  SCalendar = markBroken (super.SCalendar.override { scalendar = null; });
```

(which I initially tried but failed to make it work somehow... sorry :-(). Happy to submit another PR if there is a strong preference for this approach.
