From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm : QtQuick is not installed
Date: Thu, 14 Jan 2016 03:54:12 +0000
Message-ID: <12132.c171521696@nixpkgs.nixlore.dev>
In-Reply-To: <12132@nixpkgs.nixlore.dev>
References: <12132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12132#issuecomment-171521696
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I tried the latest from unstable, deleting /var/lib/sddm and still I cannot login.
I tried using the open source radeon driver and still no luck.

Is it a reasonable guess that it could be an authentication problem related to the systemd units which start sddm and the desktop-manager? 

Is it possible that the sddm systemd unit needs :

```
security.pam.services.kde = { allowNullPassword = true; startSession = true; };
```

adding to it's security.pam.services entry to be able to send the password?
