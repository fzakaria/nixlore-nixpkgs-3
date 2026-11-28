From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sat, 28 Nov 2026 18:53:13 +0000
Message-ID: <550761.c7244127694@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#issuecomment-7244127694
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128185313.q3OScGDGMcwj4rqUu1zDGTLZEpalFfr5n1TWln6oS4Q@z>

OK I see the objection is strong.. The most common cmake flag added here is:

```
"-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
```

And hence this suggests that cross compiling a Qt6 package that requires `qtdeclarative` will not work without a similar flag. I don't have the spoons now to check this, but I will put it in my TODO list - hopefully this week I will return with an answer. In the meantime, back to the draft state.
