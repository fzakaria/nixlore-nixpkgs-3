From: "bugaev" <bugaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip: "printer stopped, filter failed" status
Date: Thu, 06 Apr 2017 23:06:43 +0000
Message-ID: <24662.c292354867@nixpkgs.nixlore.dev>
In-Reply-To: <24662@nixpkgs.nixlore.dev>
References: <24662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24662#issuecomment-292354867
X-GitHub-Login: bugaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat @jpotier: I have installed 17.03 on a different system, from scratch. The same error messages persist in both CUPS Web interface and in a log of "cups.service":
```Apr 06 17:43:13 irene cupsd[929]: STATE: +connecting-to-device
Apr 06 17:43:13 irene cupsd[929]: Traceback (most recent call last):
Apr 06 17:43:13 irene cupsd[929]: File \"/nix/store/z14zvcilg3f44syrjnajzfqw2612c22i-hplip-3.16.5/lib/cups/filter/.hpps-wrapped\", line 204, in <module>
Apr 06 17:43:13 irene cupsd[929]: p = subprocess.Popen([\'hostname\', \'-s\'], stdout=subprocess.PIPE, stderr=subprocess.PIPE)
Apr 06 17:43:13 irene cupsd[929]: File \"/nix/store/4ka2jqn62q0nd9ilihihb2a12zp1ni7r-python-2.7.13/lib/python2.7/subprocess.py\", line 390, in __init__
Apr 06 17:43:13 irene cupsd[929]: errread, errwrite)
Apr 06 17:43:13 irene cupsd[929]: File \"/nix/store/4ka2jqn62q0nd9ilihihb2a12zp1ni7r-python-2.7.13/lib/python2.7/subprocess.py\", line 1024, in _execute_child
Apr 06 17:43:13 irene cupsd[929]: raise child_exception
Apr 06 17:43:13 irene cupsd[929]: OSError: [Errno 2] No such file or directory
Apr 06 17:43:13 irene cupsd[929]: STATE: -connecting-to-device
Apr 06 17:43:13 irene cupsd[929]: STATE: -media-empty-error,media-jam-error,hplip.plugin-error,cover-open-error,toner-empty-error,other
Apr 06 17:43:13 irene cupsd[929]: PID 1659 (/nix/store/5v0sch1w3p8nspzx4frp8havqch2dlrx-cups-progs/lib/cups/filter/hpps) stopped with status 1.
```
