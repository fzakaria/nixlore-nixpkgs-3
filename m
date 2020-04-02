From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to enable serial console tty
Date: Thu, 02 Apr 2020 20:39:42 +0000
Message-ID: <84105.c608084218@nixpkgs.nixlore.dev>
In-Reply-To: <84105@nixpkgs.nixlore.dev>
References: <84105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84105#issuecomment-608084218
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also use this:
```
{
  boot.kernelParams = [
    "console=ttyS0,115200"
    "console=tty1"
  ];
}
```
Required systemd unit will start automatically.
If you want to see boot log in serial console `"console=ttyS0,115200"` should be after `"console=tty1"`.
