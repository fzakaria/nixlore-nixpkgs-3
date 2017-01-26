From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thunderbird + enigmail fails decrypt/encrypt/sign message
Date: Thu, 26 Jan 2017 09:36:47 +0000
Message-ID: <22120.c275345094@nixpkgs.nixlore.dev>
In-Reply-To: <22120@nixpkgs.nixlore.dev>
References: <22120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22120#issuecomment-275345094
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What kind of X desktop/window manager do you have? I have awesomewm if that matters.

I've come to notice that gpg-agent as well as ssh-agent get initialized by systemd. I used to use [keychain](www.funtoo.org/Keychain) but this also seems to have issues interacting with the gpg-agent.

On another note, if I kill the running gpg-agent and then start it manually, thunderbird then shows the password prompt and doesn't ask for a while. I take this as it using the new agent.

Could it somehow be that the environment used by systemd to spawn the agent is somehow incorrect leading to an inability to open the password dialog or to default to a console only pinentry which immediately fails?

Any suggestions on how to debug this further?
