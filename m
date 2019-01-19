From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Sat, 19 Jan 2019 19:25:22 +0000
Message-ID: <48637.c455808067@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-455808067
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Log out, Suspend and Shutdown have no function.
> 
> Can you reproduce that?

Can't in QEMU. It's possible that there's a stateful variable playing a hand in this.

Do you actually ever see the dialog?

Also try getting the output when you try to select it.
This can be done by killing the `io.elementary.cerbere` process and `wingpanel`
then running `wingpanel` like
```
G_MESSAGES_DEBUG=all wingpanel
```

We have to kill cerbere because it will restart wingpanel if killed.
