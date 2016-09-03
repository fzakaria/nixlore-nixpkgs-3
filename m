From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port 2015-11-10 -> 2016-04-18
Date: Sat, 03 Sep 2016 23:53:00 +0000
Message-ID: <18228.c244576248@nixpkgs.nixlore.dev>
In-Reply-To: <18228@nixpkgs.nixlore.dev>
References: <18228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18228#issuecomment-244576248
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, I have a personal sam patch that isn't appropriate as a default, but complements the other patch I've pushed:
```
diff -c a/src/cmd/samterm/menu.c b/src/cmd/samterm/menu.c
*** a/src/cmd/samterm/menu.c    2016-04-18 21:07:22.000000000 +0300
--- b/src/cmd/samterm/menu.c    2016-04-18 21:07:22.000000000 +0300
***************
*** 22,32 ****

  enum Menu2
  {
    Cut,
    Paste,
    Snarf,
-   Plumb,
-   Look,
    Exch,
    Search,
    NMENU2 = Search,
--- 22,31 ----

  enum Menu2
  {
+   Plumb,
    Cut,
    Paste,
    Snarf,
    Exch,
    Search,
    NMENU2 = Search,
***************
*** 36,41 ****
--- 35,41 ----

  enum Menu3
  {
+   Look,
    New,
    Zerox,
    Resize,
***************
*** 45,60 ****
  };

  char  *menu2str[] = {
    "cut",
    "paste",
    "snarf",
-   "plumb",
-   "look",
    "<rio>",
    0,      /* storage for last pattern */
  };

  char  *menu3str[] = {
    "new",
    "zerox",
    "resize",
--- 45,60 ----
  };

  char  *menu2str[] = {
+   "plumb",
    "cut",
    "paste",
    "snarf",
    "<rio>",
    0,      /* storage for last pattern */
  };

  char  *menu3str[] = {
+   "look",
    "new",
    "zerox",
    "resize",
***************
*** 80,85 ****
--- 80,90 ----
        return;

    switch(m){
+   case Plumb:
+       if(hversion > 0)
+           outTsll(Tplumb, t->tag, which->p0, which->p1);
+       break;
+ 
    case Cut:
        cut(t, w, 1, 1);
        break;
***************
*** 92,113 ****
        snarf(t, w);
        break;

-   case Plumb:
-       if(hversion > 0)
-           outTsll(Tplumb, t->tag, which->p0, which->p1);
-       break;
- 
    case Exch:
        snarf(t, w);
        outT0(Tstartsnarf);
        setlock();
        break;

-   case Look:
-       outTsll(Tlook, t->tag, which->p0, which->p1);
-       setlock();
-       break;
- 
    case Search:
        outcmd();
        if(t==&cmd)
--- 97,108 ----
***************
*** 133,138 ****
--- 128,141 ----
    case -1:
        break;

+   case Look:
+       t=(Text *)which->user1;
+       if(hostlock || t->lock)
+           return;
+       outTsll(Tlook, t->tag, which->p0, which->p1);
+       setlock();
+       break;
+ 
    case New:
        if(!hostlock)
            sweeptext(1, 0);
***************
*** 308,314 ****
    if(n>=NMENU2+(menu2str[Search]!=0))
        return 0;
    p = menu2str[n];
!   if(!hostlock && !t->lock || n==Search || n==Look)
        return p;
    return paren(p);
  }
--- 311,317 ----
    if(n>=NMENU2+(menu2str[Search]!=0))
        return 0;
    p = menu2str[n];
!   if(!hostlock && !t->lock || n==Search)
        return p;
    return paren(p);
  }
```
It moved the _plumb_ middle mouse menu to the top of the menu and the _look_ command to the right mouse menu. Combined with the chording, it allows an acme-like workflow.
However, unlike the other patch which was only additive and didn't change anything, this one changes defaults so I won't submit it... Still, thought it's worth posting it somewhere :D
