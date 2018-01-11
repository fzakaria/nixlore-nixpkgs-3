From: "antonxy" <antonxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightworks: init at 14.0.0
Date: Thu, 11 Jan 2018 13:56:54 +0000
Message-ID: <25552.c356940886@nixpkgs.nixlore.dev>
In-Reply-To: <25552@nixpkgs.nixlore.dev>
References: <25552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25552#issuecomment-356940886
X-GitHub-Login: antonxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I can reproduce the crash. It does not crash on the last commit before the merge, but crashes on the commit of the merge. But the "no version information available" message also appears on the working build so that does not seem to be the issue.

`strace -f -s 900 lightworks` outputs somwhere near the crash
```
write(2, "/nix/store/gbdjahb5rwbl45a18xpqrq6z83c4zhgh-lightworks-14.0.0/lib/lightworks/ntcardvt: symbol lookup error: /nix/store/gbdjahb5rwbl45a18xpqrq6z83c4zhgh-lightworks-14.0.0/lib/lightworks/PortAudio.lwd: undefined symbol: _ZN9portaudio6System14DeviceIteratorneERKS1_\n", 263) = 263
```
so it seems there has been some change in portaudio causing this.

Indeed if I override portaudio with the version from the working commit lightworks starts again.

The reason seems to be that `System::DeviceIterator::operator!= ( System::DeviceIterator const& rhs )` was made `const`.

https://abi-laboratory.pro/tracker/compat_report/portaudio/19_20140130/190600_20161030/b4bea/abi_compat_report.html

The best solution I can think of would be to create a new package of portaudio for the old version and use that until a newer version of lightworks is released which will hopefully use the new version of portaudio. I will prepare a pull request for that.
