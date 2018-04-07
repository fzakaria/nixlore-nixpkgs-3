From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spin: fix build
Date: Sat, 07 Apr 2018 14:09:33 +0000
Message-ID: <38542.c379472083@nixpkgs.nixlore.dev>
In-Reply-To: <38542@nixpkgs.nixlore.dev>
References: <38542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38542#issuecomment-379472083
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is strange. I've also tried to download the archive from different locations (all in Germany, where I live). However I'm always confronted with reCaptcha:

```
$ wget http://spinroot.com/spin/Src/spin648.tar.gz                 ~
--2018-04-07 15:59:10--  http://spinroot.com/spin/Src/spin648.tar.gz
Resolving spinroot.com (spinroot.com)... 104.28.11.21, 104.28.10.21, 2400:cb00:2048:1::681c:a15, ...
Connecting to spinroot.com (spinroot.com)|104.28.11.21|:80... connected.
HTTP request sent, awaiting response... 403 Forbidden
2018-04-07 15:59:10 ERROR 403: Forbidden.
```
After solving the captcha in a browser and downloading the archive I have an other archive then you. 

```
$ sha256sum spin648.tar.gz                    
f092e880f31ff7e0cb12888a6e3ad851d5ebbb2b281fcb8208e21ce94afceae6  spin648.tar.gz
```
```
$ du -b spin648.tar.gz                                                      
544579	spin648.tar.gz
```

I'm really confused. We resolve the domain name to the same IP address and should therefore be connected to the same webserver (assuming there is no sort of cluster involved).

After unzipping the first layer I have the same archive as you.

```
$ gunzip -c spin648.tar.gz > spin.tar.gz                                               
$ sha256sum spin.tar.gz                                                                
0035bb114157a759e047c7f94ede0a3d7149003893914c9bbdff45e074ab6ae7  spin.tar.gz
```
