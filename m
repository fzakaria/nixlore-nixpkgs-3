From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.tcltls doesn't seem to work / add tcl.withPackages
Date: Wed, 04 Apr 2018 11:32:50 +0000
Message-ID: <38406.c378569014@nixpkgs.nixlore.dev>
In-Reply-To: <38406@nixpkgs.nixlore.dev>
References: <38406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38406#issuecomment-378569014
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure how this is usually solved in nixpkgs for tcl, but the following worked for me:

```
$ nix-shell -p tcl -p tcltls
$ export TCLLIBPATH=/nix/store/skqyvxxs4lbka6gv28pc8avs2dg019dj-tcltls-1.6.7/lib/tls1.6.7
$ tclsh
% package require tls
1.6.7
```
