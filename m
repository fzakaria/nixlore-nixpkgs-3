From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudatoolkit 10.2 is broken
Date: Fri, 31 Jan 2020 10:33:06 +0000
Message-ID: <78431.c580678922@nixpkgs.nixlore.dev>
In-Reply-To: <78431@nixpkgs.nixlore.dev>
References: <78431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78431#issuecomment-580678922
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it builds fine for me on current master on NixOS, the GUI applications actually don't work because of a missing java:
```
A Java Runtime Environment (JRE) or Java Development Kit (JDK)
must be available in order to run Nvvp. No Java virtual machine
was found after searching the following locations:
/nix/store/8lf7wd28llfp6hm8srqwkgzgrvbj5dgv-cudatoolkit-10.2.89/libnvvp/jre/bin/java
java in your current PATH
```
I'm gonna look into fixing that.

Could you provide some information on your exact setup (In the issue template this is listed as:
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.)
