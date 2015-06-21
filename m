From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-channel --update fails, tries to bunzip a HTML document (nixos-14.12 to nixos-unstable)
Date: Sun, 21 Jun 2015 14:30:43 +0000
Message-ID: <8447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8447
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed nixos-14.12 and  wanted to upgrade to unstable.
I followed nix-channel's manpage (nix-channel --add and --update).
This however fails, unpack-channel.sh tries to bunzip a HTML document:
```
# nix-channel --update
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5724  100  5724    0     0  88.0M      0 --:--:-- --:--:-- --:--:-- 88.0M
these derivations will be built:
  /nix/store/aba411gcwjqcb0gk8r5n2fvh5pv723vf-nixos-15.06pre64030.e1af50c.drv
building path(s) ‘/nix/store/r9qkkfiknfa7ksw1lladbx0kywjcqaz7-nixos-15.06pre64030.e1af50c’
bzip2: (stdin) is not a bzip2 file.
/nix/store/blyc5sprbm85ph2fmksyhrqislp9j0im-gnutar-1.28/bin/tar: This does not look like a tar archive
/nix/store/blyc5sprbm85ph2fmksyhrqislp9j0im-gnutar-1.28/bin/tar: Exiting with failure status due to previous errors
builder for ‘/nix/store/aba411gcwjqcb0gk8r5n2fvh5pv723vf-nixos-15.06pre64030.e1af50c.drv’ failed with exit code 2
error: build of ‘/nix/store/aba411gcwjqcb0gk8r5n2fvh5pv723vf-nixos-15.06pre64030.e1af50c.drv’ failed
downloading Nix expressions from ‘https://nixos.org/releases/nixos/unstable/nixos-15.06pre64030.e1af50c//nixexprs.tar.xz’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
unpacking channels...

# cat /nix/store/aba411gcwjqcb0gk8r5n2fvh5pv723vf-nixos-15.06pre64030.e1af50c.drv
Derive([("out","/nix/store/r9qkkfiknfa7ksw1lladbx0kywjcqaz7-nixos-15.06pre64030.e1af50c","","")],[],["/nix/store/0cbn4kdkwhfffdq8s6xqbn3fz87ami7a-nixos-unstable","/nix/store/d07k9w6pph9kqsx95m00245c7sqfjjpm-unpack-channel.sh","/nix/store/xf667rba4zrg3iwfl7hn8caf2kjjwn4a-nix-1.9pre4153_b64988b"],"x86_64-linux","/nix/store/dbxpkswwc7rh6g1iy6dwqklzw39hihb1-bash-4.3-p33/bin/bash",["-e","/nix/store/d07k9w6pph9kqsx95m00245c7sqfjjpm-unpack-channel.sh"],[("PATH","/nix/store/xf667rba4zrg3iwfl7hn8caf2kjjwn4a-nix-1.9pre4153_b64988b/bin:/nix/store/bnlcsbw7nhd21vw4xssnxwi9y7h2asjj-coreutils-8.23/bin"),("binaryCacheURL",""),("builder","/nix/store/dbxpkswwc7rh6g1iy6dwqklzw39hihb1-bash-4.3-p33/bin/bash"),("channelName","nixos"),("chrootDeps","/nix/store/xf667rba4zrg3iwfl7hn8caf2kjjwn4a-nix-1.9pre4153_b64988b"),("name","nixos-15.06pre64030.e1af50c"),("out","/nix/store/r9qkkfiknfa7ksw1lladbx0kywjcqaz7-nixos-15.06pre64030.e1af50c"),("preferLocalBuild","1"),("src","/nix/store/0cbn4kdkwhfffdq8s6xqbn3fz87ami7a-nixos-unstable"),("system","x86_64-linux")])
# cat /nix/store/0cbn4kdkwhfffdq8s6xqbn3fz87ami7a-nixos-unstable
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 3.2 Final//EN">
<html>
 <head>
  <title>Index of /releases/nixos/unstable/nixos-15.06pre64030.e1af50c</title>
 </head>
 <body>
<h1>Index of /releases/nixos/unstable/nixos-15.06pre64030.e1af50c</h1>
<table><tr><th><img src="/icons/blank.gif" alt="[ICO]"></th><th><a href="?C=N;O=D">Name</a></th><th><a href="?C=M;O=A">Last modified</a></th><th><a href="?C=S;O=A">Size</a></th><th><a href="?C=D;O=A">Description</a></th></tr><tr><th colspan="5"><hr></th></tr>
<tr><td valign="top"><img src="/icons/back.gif" alt="[DIR]"></td><td><a href="/releases/nixos/unstable/">Parent Directory</a>       </td><td>&nbsp;</td><td align="right">  - </td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/unknown.gif" alt="[   ]"></td><td><a href="MANIFEST">MANIFEST</a>               </td><td align="right">11-Jun-2015 22:24  </td><td align="right"> 31M</td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/unknown.gif" alt="[   ]"></td><td><a href="MANIFEST.bz2">MANIFEST.bz2</a>           </td><td align="right">11-Jun-2015 22:24  </td><td align="right">7.3M</td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/unknown.gif" alt="[   ]"></td><td><a href="binary-cache-url">binary-cache-url</a>       </td><td align="right">11-Jun-2015 22:05  </td><td align="right"> 23 </td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/unknown.gif" alt="[   ]"></td><td><a href="git-revision">git-revision</a>           </td><td align="right">11-Jun-2015 22:03  </td><td align="right"> 40 </td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/folder.gif" alt="[DIR]"></td><td><a href="manual/">manual/</a>                </td><td align="right">11-Jun-2015 22:03  </td><td align="right">  - </td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/unknown.gif" alt="[   ]"></td><td><a href="nixexprs.tar.bz2">nixexprs.tar.bz2</a>       </td><td align="right">11-Jun-2015 22:05  </td><td align="right">5.2M</td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/unknown.gif" alt="[   ]"></td><td><a href="nixexprs.tar.xz">nixexprs.tar.xz</a>        </td><td align="right">11-Jun-2015 22:32  </td><td align="right">5.4M</td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/unknown.gif" alt="[   ]"></td><td><a href="nixos-15.06pre64030.e1af50c-i686-linux.ova">nixos-15.06pre64030...&gt;</a></td><td align="right">10-Jun-2015 18:39  </td><td align="right">1.0G</td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/text.gif" alt="[TXT]"></td><td><a href="nixos-15.06pre64030.e1af50c-i686-linux.ova.sha256">nixos-15.06pre64030...&gt;</a></td><td align="right">11-Jun-2015 22:04  </td><td align="right"> 65 </td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/unknown.gif" alt="[   ]"></td><td><a href="nixos-15.06pre64030.e1af50c-x86_64-linux.ova">nixos-15.06pre64030...&gt;</a></td><td align="right">10-Jun-2015 19:46  </td><td align="right">1.0G</td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/text.gif" alt="[TXT]"></td><td><a href="nixos-15.06pre64030.e1af50c-x86_64-linux.ova.sha256">nixos-15.06pre64030...&gt;</a></td><td align="right">11-Jun-2015 22:05  </td><td align="right"> 65 </td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/unknown.gif" alt="[   ]"></td><td><a href="nixos-graphical-15.06pre64030.e1af50c-i686-linux.iso">nixos-graphical-15.0..&gt;</a></td><td align="right">10-Jun-2015 18:58  </td><td align="right">1.0G</td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/text.gif" alt="[TXT]"></td><td><a href="nixos-graphical-15.06pre64030.e1af50c-i686-linux.iso.sha256">nixos-graphical-15.0..&gt;</a></td><td align="right">11-Jun-2015 22:04  </td><td align="right"> 65 </td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/unknown.gif" alt="[   ]"></td><td><a href="nixos-graphical-15.06pre64030.e1af50c-x86_64-linux.iso">nixos-graphical-15.0..&gt;</a></td><td align="right">11-Jun-2015 10:12  </td><td align="right">1.0G</td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/text.gif" alt="[TXT]"></td><td><a href="nixos-graphical-15.06pre64030.e1af50c-x86_64-linux.iso.sha256">nixos-graphical-15.0..&gt;</a></td><td align="right">11-Jun-2015 22:04  </td><td align="right"> 65 </td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/unknown.gif" alt="[   ]"></td><td><a href="nixos-minimal-15.06pre64030.e1af50c-i686-linux.iso">nixos-minimal-15.06p..&gt;</a></td><td align="right">10-Jun-2015 18:43  </td><td align="right">320M</td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/text.gif" alt="[TXT]"></td><td><a href="nixos-minimal-15.06pre64030.e1af50c-i686-linux.iso.sha256">nixos-minimal-15.06p..&gt;</a></td><td align="right">11-Jun-2015 22:04  </td><td align="right"> 65 </td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/unknown.gif" alt="[   ]"></td><td><a href="nixos-minimal-15.06pre64030.e1af50c-x86_64-linux.iso">nixos-minimal-15.06p..&gt;</a></td><td align="right">10-Jun-2015 19:11  </td><td align="right">331M</td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/text.gif" alt="[TXT]"></td><td><a href="nixos-minimal-15.06pre64030.e1af50c-x86_64-linux.iso.sha256">nixos-minimal-15.06p..&gt;</a></td><td align="right">11-Jun-2015 22:04  </td><td align="right"> 65 </td><td>&nbsp;</td></tr>
<tr><td valign="top"><img src="/icons/unknown.gif" alt="[   ]"></td><td><a href="src-url">src-url</a>                </td><td align="right">11-Jun-2015 22:03  </td><td align="right"> 35 </td><td>&nbsp;</td></tr>
<tr><th colspan="5"><hr></th></tr>
</table>
<address>Apache/2.2.29 (Unix) DAV/2 mod_ssl/2.2.29 OpenSSL/1.0.1m PHP/5.4.41 SVN/1.8.11 Server at nixos.org Port 443</address>
</body></html>

```
Via google I found https://github.com/NixOS/nixpkgs/issues/7669#issuecomment-111706664
the suggestions in the thread to delete /nix/var/nix/channel-cache did not help.
I hope that's not a red herring and not a different issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8447
