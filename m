From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia_x11 override via overlay not possible
Date: Sat, 17 Feb 2018 09:11:46 +0000
Message-ID: <34938.c366428288@nixpkgs.nixlore.dev>
In-Reply-To: <34938@nixpkgs.nixlore.dev>
References: <34938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34938#issuecomment-366428288
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you have to use `.extend` instead:
```
linuxPackages = super.linuxPackages.extend(selfLinux: superLinux {
  nvidia_x11 = superLinux.linuxPackages....
}
```
