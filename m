From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip is missing photosmart printers
Date: Sat, 29 Jul 2017 18:25:21 +0000
Message-ID: <27740.c318849281@nixpkgs.nixlore.dev>
In-Reply-To: <27740@nixpkgs.nixlore.dev>
References: <27740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27740#issuecomment-318849281
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried adding the hplip package to `services.printing.drivers` instead of `environment.systemPackages`? Here's an example:

```
# Enable CUPS to print documents.
  services.printing.enable = true;
  services.printing.drivers = [ pkgs.hplip ];
```
