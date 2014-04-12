From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lsof fails to build on darwin
Date: Sat, 12 Apr 2014 15:26:02 +0000
Message-ID: <2219.c40283354@nixpkgs.nixlore.dev>
In-Reply-To: <2219@nixpkgs.nixlore.dev>
References: <2219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2219#issuecomment-40283354
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relaying what I said in IRC:
```
10:25 < thoughtpolice> johnw: i think you need to make configurePhase for lsof do './Configure -n darwin' when 
                       stdenv.isDarwin == true
10:25 < thoughtpolice> johnw: right now it just always does './Configure -n linux'
```
