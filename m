From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: enable vaapi/hw-accel
Date: Fri, 29 Mar 2019 08:06:46 +0000
Message-ID: <57837.c477906724@nixpkgs.nixlore.dev>
In-Reply-To: <57837@nixpkgs.nixlore.dev>
References: <57837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57837#issuecomment-477906724
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This [broke video decoding](https://www.youtube.com/watch?v=vOSQQHHbna8) on my 2011 laptop with a Radeon HD 6470M.

I used `services.xserver.videoDrivers = [ "ati" ]` and test page https://i.imgur.com/vE2uW0K.gifv

Workaround is to disable chrome://flags/#disable-accelerated-video-decode
