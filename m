From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python: indicate whether a derivation provides a Python module
Date: Fri, 20 Oct 2017 19:36:20 +0000
Message-ID: <30606.c338302920@nixpkgs.nixlore.dev>
In-Reply-To: <30606@nixpkgs.nixlore.dev>
References: <30606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30606#issuecomment-338302920
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Things that are only needed at build and test time go to ```nativeBuildInputs``` and ```checkInputs```. My point was that it would be nice if things would work automagically with what is put in ```buildInputs``` like it already does for many different places in nixpkgs. As far as I understand, it usually is implemented via shell hooks, which is why I brought up shell. It can be also implemented fully in nix, like you did here, except that nix doesn't have information whether a dependence will produce "${drv}/lib/pythonXX/" path or not, so you need to introduce ```toPythonModule``` to explicitly mark each and every derivation manually (which is not necessarily a bad thing).

Also, ```yoda``` and ```rivet``` could use ```toPythonModule``` too.
