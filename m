From: "useche" <useche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to enable serial console tty
Date: Tue, 22 Oct 2024 04:08:12 +0000
Message-ID: <84105.c2428186048@nixpkgs.nixlore.dev>
In-Reply-To: <84105@nixpkgs.nixlore.dev>
References: <84105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84105#issuecomment-2428186048
X-GitHub-Login: useche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, simply adding the `console` kernel parameter for my raspberry pi didn't work. I'm not sure why, but `systemd` didn't start the `serial-getty` service on its own. I was able to enable the GPIO serial console using the following configuration:

```
  # Enables serial console through the GPIO.
  boot.kernelParams = [ "console=ttyS1,115200" ];
  systemd.services."serial-getty@ttyS1" = {
    enable = true;
    serviceConfig.Restart = "always";

  };
```

Note how I use `ttyS1` instead of `ttyS0`.
