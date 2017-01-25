From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thunderbird + enigmail fails decrypt/encrypt/sign message
Date: Wed, 25 Jan 2017 00:17:46 +0000
Message-ID: <22120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22120
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to sign, encrypt or decrypt a message with a gnupg key that is not open in the active gpg agent, thunderbird/enigmail displays a pop-up with an error stating that it failed to encrypt/decrypt the message.

### Steps to reproduce
* Flush your keychain/gpg-agent to ensure all keys are unloaded/removed.
* Run thunderbird. 
* Install the enigmail addon and configure it to use a private key
* Restart thunderbird
* In enigmail's settings, ensure it locates the gpg2 binary correctly
* Create a new private key if necessary
* Start a new message, select to sign and encrypted message.
* Send the message to yourself. (this should fail or prompt for a password before sending)

In the last step I don't see a password prompt and I see the pop-up error almost immediately.

### Notes
I'm currently not sure if the issue is caused by gpg2 failing to display a password prompt (failing to start pinentry-gtk or anything gui?) or some other reason.
* Using `gpg2` directly from the terminal shows a graphical (GUI) pinentry.
* I don't have any explicit pinentry binary on my `gpg-agent.conf` or `gpg.conf`.

## Technical details

* System: (NixOS: 16.09.1512.6b28bd0 (Flounder))
* Nix version: (1.11.6)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22120
