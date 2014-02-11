From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ktouch starts with an empty window
Date: Tue, 11 Feb 2014 10:26:51 +0000
Message-ID: <1709.c34741948@nixpkgs.nixlore.dev>
In-Reply-To: <1709@nixpkgs.nixlore.dev>
References: <1709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1709#issuecomment-34741948
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved it using

```
packageOverrides = pkgs : with pkgs; {
   ktouchWrapped = kde4.wrapper kde4.ktouch;
};
```

Thanks for your help!
