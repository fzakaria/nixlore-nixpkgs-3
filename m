From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.09] switchboard Sound Settings crashes on open
Date: Sat, 08 Feb 2020 17:48:10 +0000
Message-ID: <79537.c583759981@nixpkgs.nixlore.dev>
In-Reply-To: <79537@nixpkgs.nixlore.dev>
References: <79537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79537#issuecomment-583759981
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't reproduce this in a vm, but the sound card wasn't setup to be available in qemu.
Could you do this in a terminal:
```
G_MESSAGES_DEBUG=all io.elementary.switchboard
trigger the segfault

coredumpctl gdb
bt
```

How did you install switchboard? (pantheon's settings)
