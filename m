From: "nbCloud91" <nbCloud91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Aspell returns an empty dictionary list
Date: Tue, 15 Oct 2024 13:22:39 +0000
Message-ID: <29492.c2413905701@nixpkgs.nixlore.dev>
In-Reply-To: <29492@nixpkgs.nixlore.dev>
References: <29492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29492#issuecomment-2413905701
X-GitHub-Login: nbCloud91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue, when I use the aspellWithDicts package, upon doing normal checks like:
```
aspell --lang=en_US --encoding=utf-8 check tmp.error
```
 it works. But when I run it to create a master file needed for recoll
 ```
 aspell --lang=en_US --encoding=utf-8 create master /home/username/.recoll/aspdict.en.rws
 ```
  it starts to look for dict files in the directory where it does not exist
  ```
  Error: The language "en_US" is not known. This is probably because: the file "/nix/store/1amvdri3kwnv0bhz3bx0ix1zmrkrhip8-aspell-0.60.8.1/lib/aspell/en_US.dat" can not be opened for reading.
  ```
  
  Is there any workaround?
