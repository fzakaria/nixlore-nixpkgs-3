From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper way of creating a hook for network devices?
Date: Thu, 19 Jan 2017 19:56:31 +0000
Message-ID: <21920.c273881040@nixpkgs.nixlore.dev>
In-Reply-To: <21920@nixpkgs.nixlore.dev>
References: <21920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21920#issuecomment-273881040
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now googled and experimented a bit and found out that it seems to work well to put a script in '/etc/ModemManager/dispatcher.d'. The first argument that is received by the script is the name of the interface and the second argument can be either 'up' or 'down'. One strange thing is that the interface names are different depending on if it is an up or down event. Anyhow, that is not a big issue for me.

Since I am not so keen on explicitly creating scripts or even symbolic links in /etc/ModemManager/dispatcher.d, I would rather have it as part of the NixOS configuration. Could we add this support?

I am thinking about adding the following attributes in some kind of format for NixOS configuration:

_interface-name user-name command-name_
_state user-name command-name_
_interface-name state user-name command-name_
_user-name command-name_

I suppose it is rather self explaining, but I will explain anyhow. :)

_command-name_: what command to run when a network interface changes state
_user-name_: what user to run the command
_interface-name_: what interface to trigger the command.
_state_: what interface's state to execute the command.

Feedback on this is very welcome.
