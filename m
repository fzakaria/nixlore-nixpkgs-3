From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration dies on line 326
Date: Fri, 09 Oct 2015 15:19:13 +0000
Message-ID: <10261.c146901148@nixpkgs.nixlore.dev>
In-Reply-To: <10261@nixpkgs.nixlore.dev>
References: <10261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10261#issuecomment-146901148
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the check in switch-to-configuration only worked when editing the file directly, when I tried to automate it by creating a script to do it for me, it did not work. After doing garbage collection it broke saying init-interface-version is missing in nixos-15.09.517.5f8e6fb, but using nixos-switch boot still works. Since after doing a nixos-install via a USB, the missing file bug still persists, I cannot test whether nixos-switch boot would have worked to prevent the /proc/1/exe issue, but I think it would have.

I will just continue to use nixos-rebuild boot instead for now and will just hope that the problem is isolated to using switch.
