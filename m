From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropython: init at 1.12
Date: Wed, 04 Dec 2019 23:26:10 +0000
Message-ID: <74964.c561888664@nixpkgs.nixlore.dev>
In-Reply-To: <74964@nixpkgs.nixlore.dev>
References: <74964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74964#issuecomment-561888664
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have any usecase for this? 

I'm using the linux build to write networking code for ESP8266/ESP32 locally rather than directly on the microcontroller. Maybe this is useful for other nixpkgs users as well.

> As it is packaged now it just produces Unix binary, which is not very useful.

It's quite nice if you write micropython code, and want to run it on Linux. The binary contains a standard library with ussl, usocket, upip, etc. 

You can for example use it to install micropython-libs in $HOME/.micropython by running `micropython -m upip install umqtt.simple`
