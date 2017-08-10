From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `optipng`: Segmentation Fault in master
Date: Thu, 10 Aug 2017 13:51:46 +0000
Message-ID: <28106.c321557105@nixpkgs.nixlore.dev>
In-Reply-To: <28106@nixpkgs.nixlore.dev>
References: <28106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28106#issuecomment-321557105
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading into the causing commit's comments made me try 

```
  preConfigure = ''
    export LD=$CC
  '';
```

which seems to work around the issue. However, I'm hesitant to commit this as a fix without understanding the issue here.
