From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Skype with qGtkStyle
Date: Sat, 18 Jun 2016 21:48:24 +0000
Message-ID: <16318.c226966839@nixpkgs.nixlore.dev>
In-Reply-To: <16318@nixpkgs.nixlore.dev>
References: <16318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16318#issuecomment-226966839
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 $ strace -ff -o skype/strace.log -e file -- skype --disable-cleanlooks -style GTK+

/nix/store/skdviqr54n2c04l9fa7vywp3i7iw94yz-skype-4.3.0.37/libexec/skype/skype: unrecognized option '-

 $ cd skype                                                                        
 $ ls

strace.log.30036  strace.log.30044  strace.log.30049  strace.log.30055  strace.log.30060  strace.log.30066  strace.log.30072  strace.log.30078  strace.log.30083  strace.log.30088  strace.log.30094  strace.log.30111  strace.log.30172  strace.log.30234
strace.log.30037  strace.log.30045  strace.log.30050  strace.log.30056  strace.log.30061  strace.log.30067  strace.log.30073  strace.log.30079  strace.log.30084  strace.log.30090  strace.log.30095  strace.log.30112  strace.log.30223  strace.log.30239
strace.log.30038  strace.log.30046  strace.log.30051  strace.log.30057  strace.log.30062  strace.log.30068  strace.log.30074  strace.log.30080  strace.log.30085  strace.log.30091  strace.log.30096  strace.log.30113  strace.log.30224
strace.log.30039  strace.log.30047  strace.log.30052  strace.log.30058  strace.log.30064  strace.log.30069  strace.log.30075  strace.log.30081  strace.log.30086  strace.log.30092  strace.log.30097  strace.log.30114  strace.log.30231
strace.log.30042  strace.log.30048  strace.log.30054  strace.log.30059  strace.log.30065  strace.log.30071  strace.log.30076  strace.log.30082  strace.log.30087  strace.log.30093  strace.log.30098  strace.log.30171  strace.log.30233

 $ ag gtk

strace.log.30036
1:execve("/run/current-system/sw/bin/skype", ["skype", "--disable-cleanlooks", "-style", "GTK+"], [/* 90 vars */]) = 0
60:execve("/nix/store/skdviqr54n2c04l9fa7vywp3i7iw94yz-skype-4.3.0.37/libexec/skype/skype", ["/nix/store/skdviqr54n2c04l9fa7vy"..., "--resources=/nix/store/skdviqr54"..., "--disable-cleanlooks", "-style", "GTK+"], [/* 89 vars */]) = 0

 $ ag style

strace.log.30036
1:execve("/run/current-system/sw/bin/skype", ["skype", "--disable-cleanlooks", "-style", "GTK+"], [/* 90 vars */]) = 0
60:execve("/nix/store/skdviqr54n2c04l9fa7vywp3i7iw94yz-skype-4.3.0.37/libexec/skype/skype", ["/nix/store/skdviqr54n2c04l9fa7vy"..., "--resources=/nix/store/skdviqr54"..., "--disable-cleanlooks", "-style", "GTK+"], [/* 89 vars */]) = 0
3103:stat64("/nix/store/h2da59ns8a6gyma53yn27zrc0b73bg12-qt-4.8.7/lib/qt4/plugins/styles/.", 0xfff0e2a0) = -1 ENOENT (No such file or directory)
3104:stat64("/nix/store/skdviqr54n2c04l9fa7vywp3i7iw94yz-skype-4.3.0.37/libexec/skype/styles/.", 0xfff0e2a0) = -1 ENOENT (No such file or directory)

 $ ls /nix/store/skdviqr54n2c04l9fa7vywp3i7iw94yz-skype-4.3.0.37/libexec/skype/styles/

ls: cannot access '/nix/store/skdviqr54n2c04l9fa7vywp3i7iw94yz-skype-4.3.0.37/libexec/skype/styles/': No 
such file or directory

 $ ls /nix/store/h2da59ns8a6gyma53yn27zrc0b73bg12-qt-4.8.7/lib/qt4/plugins/styles/    

ls: cannot access '/nix/store/h2da59ns8a6gyma53yn27zrc0b73bg12-qt-4.8.7/lib/qt4/plugins/styles/': No such file or directory

```
