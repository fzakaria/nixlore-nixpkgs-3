From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: crash on some instructions involving openblas
Date: Sat, 03 Mar 2018 02:36:55 +0000
Message-ID: <36235.c370109790@nixpkgs.nixlore.dev>
In-Reply-To: <36235@nixpkgs.nixlore.dev>
References: <36235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36235#issuecomment-370109790
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the traceback it presumably crashes here:
````
/nix/store/hiswy06xkmq02xxwhjji24vg0ffp17md-sage-8.1/lib/libopenblas.so.0(dgemm_oncopy+0x4)[0x7f1a6f38d004]
````
which is
````
  0x1d5004 <dgemm_oncopy+4>:	femms  
````
which indeed is an AMD-only instruction (MMX? thought that would be long obsolete by now...)
