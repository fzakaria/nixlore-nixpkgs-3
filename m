From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong localtime and UTC times
Date: Mon, 12 Feb 2018 13:57:52 +0000
Message-ID: <34874.c364929800@nixpkgs.nixlore.dev>
In-Reply-To: <34874@nixpkgs.nixlore.dev>
References: <34874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34874#issuecomment-364929800
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are setting `hardwareClockInLocalTime` to `false` but your hardware clock (RTC), in fact, uses your local time. Just set the time correctly, it will also update your hardware clock.

If you dual boot with Windows, you will also need to [let it know about UTC RTC](https://superuser.com/questions/975717/does-windows-10-support-utc-as-bios-time), in order not to change it back.
