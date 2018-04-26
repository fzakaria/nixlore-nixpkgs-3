From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xelatex does not find some fonts
Date: Thu, 26 Apr 2018 20:49:57 +0000
Message-ID: <39567.c384784580@nixpkgs.nixlore.dev>
In-Reply-To: <39567@nixpkgs.nixlore.dev>
References: <39567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39567#issuecomment-384784580
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because ```xelatex``` uses ```TU``` encoding by default whereas ```pdftex``` will use ```OT1```. You can switch it by adding
```tex
\usepackage[OT1]{fontenc}
```
