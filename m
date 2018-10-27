From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: clean up
Date: Sat, 27 Oct 2018 16:33:36 +0000
Message-ID: <49254.c433635239@nixpkgs.nixlore.dev>
In-Reply-To: <49254@nixpkgs.nixlore.dev>
References: <49254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49254#issuecomment-433635239
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libsecret is a library for storing and retrieving passwords and other secrets. It communicates with the "Secret Service" using D-Bus. gnome-keyring and ksecretservice are both implementations of a Secret Service. 

Clearly, it, too, needs to be made optional to make this usable without the rest of GNOME.

The problem is that with that plugin enabled remmina will try to store all secrets using it which will fail if you don't run those services.

Looking at the source, I think it needs the following now:

```
preConfigure = optionalString (!gnomeSupport) ''
  substituteInPlace CMakeLists.txt \
    --replace "add_subdirectory(plugins/secret)" ""
'';
```
