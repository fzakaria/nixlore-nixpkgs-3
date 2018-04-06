From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub: terminal_output console
Date: Fri, 06 Apr 2018 11:33:17 +0000
Message-ID: <37013.c379226915@nixpkgs.nixlore.dev>
In-Reply-To: <37013@nixpkgs.nixlore.dev>
References: <37013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37013#issuecomment-379226915
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, worked with this config:
```
    loader.grub.extraConfig = "
      serial --speed=115200 --unit=0 --word=8 --parity=no --stop=1
      terminal_input console
      terminal_output console
    ";
```
