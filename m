From: "bman7903" <bman7903@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Sun, 25 Mar 2018 14:33:38 +0000
Message-ID: <17460.c375974958@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-375974958
X-GitHub-Login: bman7903
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yall are silly.  This is not as complicated as your making it out to be.  your path is preventing you from changing namespaces.  Check to make sure you have xattr enabled on your /usr/lib partition as a advanced option.  This is as simple as zfs set xattr=yes zpool/usr on real systems, you can use fstab otherwise if you are lost.  Finally cd to the /usr/lib/chromium directory and invoke ./chromium from that directory.  Some one say some thing about memory?  silly rabbit, tricks are for kids.  Building out of tree from source would also work.  I find that to be the answer to any problem, learn how the thing is built then do it yourself.  Or we can just blame debian until the end of time... I like both options.
