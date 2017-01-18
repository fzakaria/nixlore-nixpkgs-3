From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R's Sweave.sty not accessible to texlive
Date: Wed, 18 Jan 2017 12:19:44 +0000
Message-ID: <21952.c273461254@nixpkgs.nixlore.dev>
In-Reply-To: <21952@nixpkgs.nixlore.dev>
References: <21952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21952#issuecomment-273461254
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code I posted was not correct. The following commit make it at least compile: https://github.com/Mic92/nixpkgs/commit/8b65b516d097ab562958d09d64b44f39e2101456. However I did not check the actually functionality: 
If works for you, feel free to submit a pull request.

```
environment.systemPackages = with pkgs; [
  texlive.combine {
    R = { pkgs = [ R ]; };
  }
];
```
