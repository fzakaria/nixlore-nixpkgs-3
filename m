From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tightvnc: add patches for CVE-2019-8287, CVE-2019-15678, CVE-2019-15679 & CVE-2019-15680
Date: Sun, 24 Nov 2019 15:57:51 +0000
Message-ID: <73970.r321970016@nixpkgs.nixlore.dev>
In-Reply-To: <73970@nixpkgs.nixlore.dev>
References: <73970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73970#pullrequestreview-321970016
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good job on adapting those patches to tightvnc 1.x
but running a nix-review I notice that `vncviewer` binary is now missing.

Seems those patches introduce some build failures

```console
In file included from rfbproto.c:1270:
corre.c: In function 'HandleCoRRE8':
corre.c:59:25: error: 'RFB_BUFFER_SIZE' undeclared (first use in this function); did you mean 'ZLIB_BUFFER_SIZE'?
     if (hdr.nSubrects > RFB_BUFFER_SIZE / (4 + (BPP / 8)) || !ReadFromRFBServer(client, client->buffer, hdr.nSubrects * (4 + (BPP / 8))))
                         ^~~~~~~~~~~~~~~
                         ZLIB_BUFFER_SIZE
corre.c:59:25: note: each undeclared identifier is reported only once for each function it appears in
corre.c:59:81: error: 'client' undeclared (first use in this function); did you mean 'XEvent'?
     if (hdr.nSubrects > RFB_BUFFER_SIZE / (4 + (BPP / 8)) || !ReadFromRFBServer(client, client->buffer, hdr.nSubrects * (4 + (BPP / 8))))
                                                                                 ^~~~~~
                                                                                 XEvent
corre.c:59:63: error: too many arguments to function 'ReadFromRFBServer'
     if (hdr.nSubrects > RFB_BUFFER_SIZE / (4 + (BPP / 8)) || !ReadFromRFBServer(client, client->buffer, hdr.nSubrects * (4 + (BPP / 8))))
                                                               ^~~~~~~~~~~~~~~~~
```

Then in install phase
```console
Copying vncviewer/vncviewer -> /nix/store/981ad5phnclvhihhvgzgll4yif6a9yfn-tightvnc-1.3.10/bin/vncviewer
cp: cannot stat 'vncviewer/vncviewer': No such file or directory
```
