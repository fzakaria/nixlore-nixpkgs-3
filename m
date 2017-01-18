From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R's Sweave.sty not accessible to texlive
Date: Wed, 18 Jan 2017 00:23:52 +0000
Message-ID: <21952.c273344535@nixpkgs.nixlore.dev>
In-Reply-To: <21952@nixpkgs.nixlore.dev>
References: <21952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21952#issuecomment-273344535
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try to create a texlive variant which includes R?

**Updated example**

```
environment.systemPackages = with pkgs; [
  (pkgs.texlive.combine {                                                                                                                                                          
     inherit (texlive) scheme-basic;
     inherit R;
  })
];    
```
